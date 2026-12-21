class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.10.0/cwt-0.10.0-aarch64-darwin.tar.gz"
  sha256 "26144204cfce0e2ed8ad7d61abacd719884ea9704dc668143d5f4eea01703591"
  version "0.10.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.10.0-commit-c33a70051c9026e4edb9b27916bacdbe944c0c3a", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
