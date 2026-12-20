class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.5.0/cwt-0.5.0-aarch64-darwin.tar.gz"
  sha256 "07176aed4ca05f2824762d68cf162ec04cb17475ffe9d97ccb9102622de5a3f2"
  version "0.5.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.5.0-commit-aa85637d668e27981f15640a3cce14a165e4cdbf", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
