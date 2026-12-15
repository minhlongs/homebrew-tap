class Qk < Formula
  desc "QuantKit Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM)"
  homepage "https://github.com/minhlongs/algo-trader"
  url "https://github.com/minhlongs/algo-trader/releases/download/qk-v1.1.0/quantkit-v1.1.0.tar.gz"
  sha256 "e59c635321c9c3b1a92c33d2780749e819fb7f3cec5f5354e3a05da7b339b410"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"qk").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" --no-warnings "#{libexec}/scripts/quantkit/qk.mjs" "$@"
    EOS
    chmod 0755, bin/"qk"
  end

  test do
    out = shell_output("#{bin}/qk auth machine-id --json")
    assert_match "machineHash", out
  end
end
