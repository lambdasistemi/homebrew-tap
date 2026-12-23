class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.14.0/cwt-0.14.0-aarch64-darwin.tar.gz"
  sha256 "22736a9b93a28be90b5660533820dc302b4739406fd7c0cd4135db4a24b69a02"
  version "0.14.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.14.0-commit-e66c0eb65ed333f13f411b7f85c920dae1fb8e9d", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
