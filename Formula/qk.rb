class Qk < Formula
  desc "QuantKit Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM)"
  homepage "https://github.com/minhlongs/algo-trader"
  url "https://github.com/minhlongs/algo-trader/releases/download/qk-v1.3.0/quantkit-v1.3.0.tar.gz"
  sha256 "cf3636205178dcd7aa881be03ec1363a3e2f12204be4fc0b4e3068bcd41e66a6"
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
