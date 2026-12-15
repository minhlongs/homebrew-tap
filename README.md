# QuantKit Homebrew Tap

Official Homebrew tap for **QuantKit (`qk`)** — Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM, $0 Apple Dev).

## 1-Command Install & Launch

### macOS (Recommended)
```bash
brew install minhlongs/tap/qk && qk
```

### Universal (macOS / Linux — curl + mandatory SHA-256)
```bash
curl -fsSL https://github.com/minhlongs/algo-trader/releases/latest/download/install.sh | sh
```

Running `qk` automatically detects your hardware (Apple Silicon RAM / `:8090`), lets you choose **Local Qwen4 Metal (Hugging Face resume)**, **Cloud BYOK (`0600`)**, or **Instant Observer Mode (0 MB)**, handles inline license activation, and opens **War Room Binh Phap TUI**. Re-run `qk setup` anytime.
