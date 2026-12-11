class Sckw < Formula
  desc "The simple Cardano KERI wallet command line"
  homepage "https://github.com/lambdasistemi/simple-cardano-keri-wallet"
  url "https://github.com/lambdasistemi/simple-cardano-keri-wallet/releases/download/v0.2.0/sckw-0.2.0-aarch64-darwin.tar.gz"
  sha256 "5535f5781b547e57224d564c1b27e64482e041539ecd2654e0211189c9ddf1c4"
  version "0.2.0"


  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/sckw"
  end

  test do
assert_match "sckw 0.2.0 (commit ea53f07)", shell_output("#{bin}/sckw --version")
system "#{bin}/sckw", "--help"
system "#{bin}/sckw", "balance", "--help"
system "#{bin}/sckw", "pay", "--help"
system "#{bin}/sckw", "kel", "--help"

  end
end
