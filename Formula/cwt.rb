class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.9.0/cwt-0.9.0-aarch64-darwin.tar.gz"
  sha256 "2227baa191fd82ced88548b8ffb6ada6ce1264ca3fb36d0a84a34c124bb1ed12"
  version "0.9.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.9.0-commit-3d46e8b49875b3f6b4213f9e2dd5d9ad9c3a619f", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
