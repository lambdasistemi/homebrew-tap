class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.11.0/cwt-0.11.0-aarch64-darwin.tar.gz"
  sha256 "6f1255c1f641bc9d648d6b9ee83f6a5f3818f34ca4cd6ea0006dce4a290a6aca"
  version "0.11.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.11.0-commit-62bc109553a820dbfb6806315f8efea719b1c1ab", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
