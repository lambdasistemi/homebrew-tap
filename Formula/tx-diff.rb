class TxDiff < Formula
  desc "Compare Conway transactions with blueprint-aware data diffs"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/tx-diff-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "0fcde72e19b24950858793246de14c684bc87e1bb6611bc84e89205c51c3fc18"
  version "0.2.4.0"


  def install
    bin.install "bin/tx-diff"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/tx-diff 2>&1", 1)
assert_match "Usage:", output

  end
end
