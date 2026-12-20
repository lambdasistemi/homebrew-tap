class CardanoTxGenerator < Formula
  desc "Synthetic Cardano transaction load generator"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/cardano-tx-generator-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "f28bc89c9d61317641d0542457aa0d27f328260c0d575589eb1eea5c06c5395b"
  version "0.2.4.0"


  def install
    bin.install "bin/cardano-tx-generator"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/cardano-tx-generator 2>&1", 1)
assert_match "--relay-socket PATH", output

  end
end
