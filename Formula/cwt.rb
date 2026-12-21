class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.9.1/cwt-0.9.1-aarch64-darwin.tar.gz"
  sha256 "0aa23be5b135033d33c06838795b5a5580ff7a7f5bc544383795e541a8a96980"
  version "0.9.1"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.9.1-commit-c9a6c019d6b4bfffe31483ae108277538b90d013", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
