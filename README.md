# LaTeX Renderer Homebrew tap

Install the LaTeX Renderer client on macOS with Homebrew. The formula supports
Apple Silicon and Intel Macs.

```sh
brew install n624-dev/tap/n624-latex
n624-latex setup
```

Enter the API key issued by your LaTeX Renderer server. From the folder that
contains `main.tex`, run `n624-latex main.tex` to create a PDF.

```sh
brew upgrade n624-dev/tap/n624-latex
brew uninstall n624-dev/tap/n624-latex
```

The formula downloads a versioned client archive and checks its SHA-256.
See the [LaTeX Renderer installation guide](https://latex-render.n624.jp/docs/client/)
for connection settings and migration from the standalone installer.
