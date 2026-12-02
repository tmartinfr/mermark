# Mermark

Chrome extension that renders `.md` / `.markdown` files (local or served as text) as HTML, including ` ```mermaid ` diagrams.

## Install

1. `npm install` (copies marked, DOMPurify and mermaid into `vendor/`)
2. Open `chrome://extensions`, enable Developer mode, click **Load unpacked**, pick this folder.
3. For local files: open the extension's **Details** and enable **Allow access to file URLs**.

## Test

```sh
CHROME=/path/to/chrome-for-testing npm test
```

Branded Google Chrome ignores `--load-extension`, so the test needs a Chrome for Testing binary
(e.g. `npx @puppeteer/browsers install chrome@stable`).
