class SckwDev < Formula
  desc "The simple Cardano KERI wallet command line"
  homepage "https://github.com/lambdasistemi/simple-cardano-keri-wallet"
  url "https://github.com/lambdasistemi/simple-cardano-keri-wallet/releases/download/v0.2.0-rc.1/sckw-0.1.0-bc177a8-aarch64-darwin.tar.gz"
  sha256 "8ee32a4ec8c036e25b4c7d832f7f1b70609b41aea48caf92293053b64bb80f6b"
  version "0.1.0-bc177a8"

  conflicts_with "sckw", because: "both install the command sckw"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/sckw"
  end

  test do
assert_match "sckw 0.1.0 (commit bc177a8)", shell_output("#{bin}/sckw --version")
system "#{bin}/sckw", "--help"
system "#{bin}/sckw", "balance", "--help"
system "#{bin}/sckw", "pay", "--help"
system "#{bin}/sckw", "kel", "--help"

  end
end
