class Qk < Formula
  desc "QuantKit Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM)"
  homepage "https://github.com/minhlongs/algo-trader"
  url "https://github.com/minhlongs/algo-trader/releases/download/qk-v1.0.1/quantkit-v1.0.1.tar.gz"
  sha256 "cf1563a01800e24289687736fd388f400484e0dcce90d28cdea9236d2a6a0a69"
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
