class Cwt < Formula
  desc "Cardano wallet operator: keep a signing key in an age vault, check, sign and submit transactions"
  homepage "https://github.com/lambdasistemi/cardano-wallet-tools"
  url "https://github.com/lambdasistemi/cardano-wallet-tools/releases/download/v0.7.0/cwt-0.7.0-aarch64-darwin.tar.gz"
  sha256 "236002a8653b121dfb65c8f80ab0635864b630f24c078248ef4dc4a72aba01e5"
  version "0.7.0"


  def install
    bin.install "bin/cwt"
    (libexec/"lib").install Dir["libexec/lib/*"]
  end

  test do
assert_match "cwt 0.7.0-commit-395ebebdc37cf5fa7aa2648d34efd4c01208291a", shell_output("#{bin}/cwt --version")
system "#{bin}/cwt", "--help"
system "#{bin}/cwt", "bundle", "check", "--help"
system "#{bin}/cwt", "send", "--help"

  end
end
