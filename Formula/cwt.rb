class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.12.1/cwt-0.12.1-aarch64-darwin.tar.gz"
  sha256 "0fe808f542006e15f4540a0c82c1e88895b7278e1195c9c2a3862536136caddf"
  version "0.12.1"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.12.1-commit-dc7d385e7a19ec35156cdae046c992c608dfbb76", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
