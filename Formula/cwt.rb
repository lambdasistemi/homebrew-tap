class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.6.0/cwt-0.6.0-aarch64-darwin.tar.gz"
  sha256 "b750c486a1222d670bc7de5bb61ac8d5a3a9c765db00dac835618683cc9c8d19"
  version "0.6.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.6.0-commit-ddb9243aac6aad71b924fc7a910544af6096ff55", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
