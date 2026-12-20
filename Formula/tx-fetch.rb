class TxFetch < Formula
  desc "Walk a closure of Conway transactions over Blockfrost and write one CBOR per tx"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/tx-fetch-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "3a7c52ee392202e6b9f72490cf428155f9b43c6db25bd4ca68961dce08b8053b"
  version "0.2.4.0"


  def install
    bin.install "bin/tx-fetch"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/tx-fetch 2>&1", 1)
assert_match "Usage:", output

  end
end
