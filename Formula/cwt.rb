class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.4.0/cwt-0.4.0-aarch64-darwin.tar.gz"
  sha256 "8d2b351944e2330a75203df7b7dfa8154d6862b24affe7693e4863c9fa90b73a"
  version "0.4.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.4.0-commit-77734b697f647f8b2869b71db65dec3b2bc7151f", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
