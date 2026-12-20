class TxSign < Formula
  desc "Encrypted signing-key vault and detached witness emitter for Cardano"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/tx-sign-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "2b4b0be7d862878debbf14163fd4f31953d9aed2b5118f9788a1d43900de7adc"
  version "0.2.4.0"


  def install
    bin.install "bin/tx-sign"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/tx-sign 2>&1", 1)
assert_match "Usage:", output

  end
end
