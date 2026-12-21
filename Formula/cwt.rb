class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.8.0/cwt-0.8.0-aarch64-darwin.tar.gz"
  sha256 "a7fab007a37d3b9ea74ffccb5ed03dde2a5fe96b47a63a1cfdb62cc274a42ec0"
  version "0.8.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.8.0-commit-19a1fe4b2c05039578baa0c8a03369e12e68c2a1", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
