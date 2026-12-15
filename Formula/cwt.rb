class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.2.0/cwt-0.2.0-aarch64-darwin.tar.gz"
  sha256 "a310c7ef7a320eef43fe12d8cc18d2ecf25c364fb30f92438a83e1f9716d4226"
  version "0.2.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.2.0-commit-cb9ba31c544b65df35a6ab11031094c67c57c230", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
