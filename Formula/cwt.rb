class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.13.0/cwt-0.13.0-aarch64-darwin.tar.gz"
  sha256 "f8e93379e195879b416e16f30fee824f5c3a8e4966e79491731650a3e6527c89"
  version "0.13.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.13.0-commit-237841b665bf0037227830c1ea9fe88ff0dd9d31", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
