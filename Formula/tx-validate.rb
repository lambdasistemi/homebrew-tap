class TxValidate < Formula
  desc "Conway Phase-1 pre-flight against a local cardano-node"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/tx-validate-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "e8e1a5558a6e438124d5aaee9651df53d8dabc6d24bbc4a88229aded09994776"
  version "0.2.4.0"


  def install
    bin.install "bin/tx-validate"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/tx-validate 2>&1", 1)
assert_match "tx-validate", output

  end
end
