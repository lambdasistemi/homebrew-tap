class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.12.0/cwt-0.12.0-aarch64-darwin.tar.gz"
  sha256 "d72c07a254740f689eea8bfe593ac92d1a8a383c8b15d4475abcb6cfd85dfa73"
  version "0.12.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.12.0-commit-f3ff90021eb4fc85a53faef34b9b5f2577e8195f", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
