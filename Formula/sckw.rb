class Sckw < Formula
  desc "The simple Cardano KERI wallet command line"
  homepage "https://github.com/lambdasistemi/simple-cardano-keri-wallet"
  url "https://github.com/lambdasistemi/simple-cardano-keri-wallet/releases/download/v0.3.0/sckw-0.3.0-aarch64-darwin.tar.gz"
  sha256 "e64336b803b80e3294fa510920cb7581e54dd6185e923c9a16a225003ece5ffa"
  version "0.3.0"


  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/sckw"
  end

  test do
assert_match "sckw 0.3.0 (commit 341a43b)", shell_output("#{bin}/sckw --version")
system "#{bin}/sckw", "--help"
system "#{bin}/sckw", "balance", "--help"
system "#{bin}/sckw", "pay", "--help"
system "#{bin}/sckw", "kel", "--help"

  end
end
