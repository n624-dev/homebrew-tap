require "shellwords"

class N624Latex < Formula
  desc "Render LaTeX documents using LaTeX Renderer"
  homepage "https://github.com/n624-dev/latex-renderer"
  url "https://github.com/n624-dev/latex-renderer/releases/download/v1.10.1/latex-renderer-client-1.10.1.zip"
  version "1.10.1"
  sha256 "6f97f1c584196ca76a38aa2211742e91b95f49feadd232f4aaae8d0fb4616ea0"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "node@24"

  def install
    libexec.install "app", "skill"
    pkgshare.install "LUCIDE-LICENSE.txt"
    pkgshare.install "LICENSE" if File.exist?("LICENSE")
    bin.mkpath
    entries = {
      "n624-latex"         => "latex-render.cjs",
      "latex-render"       => "latex-render.cjs",
      "latex-render-admin" => "latex-render-admin.mjs",
      "latex-renderer-mcp" => "latex-renderer-mcp.cjs",
    }
    node = Formula["node@24"].opt_bin/"node"
    entries.each do |name, entry|
      settings = {
        "N624_LATEX_PACKAGE"             => "homebrew",
        "LATEX_RENDER_INSTALL_DIRECTORY" => opt_libexec.to_s,
        "LATEX_RENDER_BIN_DIRECTORY"     => (HOMEBREW_PREFIX/"bin").to_s,
      }
      if name == "latex-renderer-mcp"
        settings["LATEX_RENDER_CLI_PATH"] = (HOMEBREW_PREFIX/"bin/latex-render").to_s
      end
      exports = settings.map { |key, value| "export #{key}=#{Shellwords.escape(value)}" }
      if name == "n624-latex"
        mcp = Shellwords.join([node.to_s, (libexec/"app/latex-renderer-mcp.cjs").to_s])
        exports << 'if [ "$1" = mcp ]; then'
        exports << '  shift'
        exports << "  export LATEX_RENDER_CLI_PATH=#{Shellwords.escape((HOMEBREW_PREFIX/"bin/latex-render").to_s)}"
        exports << "  exec #{mcp} \"$@\""
        exports << 'fi'
        exports << 'export N624_LATEX_COMMAND=1'
      end
      command = Shellwords.join([node.to_s, (libexec/"app"/entry).to_s])
      launcher = bin/name
      launcher.write(["#!/bin/sh", *exports, "exec #{command} \"$@\"", ""].join("\n"))
      launcher.chmod 0755
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{Shellwords.escape((bin/"n624-latex").to_s)} --version").strip
  end
end
