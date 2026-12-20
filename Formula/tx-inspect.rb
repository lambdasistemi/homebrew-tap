class TxInspect < Formula
  desc "Render Conway transactions as structured, human-readable reports"
  homepage "https://github.com/lambdasistemi/cardano-tx-tools"
  url "https://github.com/lambdasistemi/cardano-tx-tools/releases/download/v0.2.4.0/tx-inspect-0.2.4.0-aarch64-darwin.tar.gz"
  sha256 "1c79ffcdf3eddde05cda404d21fe9ed5326dec980df73a852816c1b1848aa718"
  version "0.2.4.0"


  def install
    bin.install "bin/tx-inspect"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
output = shell_output("#{bin}/tx-inspect 2>&1", 1)
assert_match "Usage:", output

  end
end
