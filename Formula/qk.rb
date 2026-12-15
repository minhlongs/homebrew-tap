class Qk < Formula
  desc "QuantKit Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM)"
  homepage "https://github.com/minhlongs/algo-trader"
  url "https://github.com/minhlongs/algo-trader/releases/download/qk-v1.4.0/quantkit-v1.4.0.tar.gz"
  sha256 "66cefb3822c54a77c11ce12705f481a5a01c1bc14f5c008e8381565d63ca988a"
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
