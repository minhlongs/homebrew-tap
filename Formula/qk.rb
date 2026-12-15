class Qk < Formula
  desc "QuantKit Solo High-Quant CLI & Binh Phap TUI (zero-dependency Node.js ESM)"
  homepage "https://github.com/minhlongs/algo-trader"
  url "https://github.com/minhlongs/algo-trader/releases/download/qk-v1.2.0/quantkit-v1.2.0.tar.gz"
  sha256 "9cf844a78151ec1014b41aa8db362c477a816386970baa4a4fa4c3d7f3431827"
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
