class SingularAT11 < Formula
  desc "Registry of unique keys on Cardano: singular, open-datum and a private development node"
  homepage "https://lambdasistemi.github.io/singular/"
  url "https://github.com/lambdasistemi/singular/releases/download/v1.1.0/singular-1.1.0-aarch64-darwin.tar.gz"
  sha256 "91ba2b5b05fd35dc7c348ac596274f1eaa463f74a54e2939b6f6f53fadd1460e"
  version "1.1.0"

  keg_only :versioned_formula

  conflicts_with "singular", because: "both install the same commands"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/singular", libexec/"bin/open-datum", libexec/"bin/devnet"
  end

  test do
    %w[singular open-datum devnet].each do |program|
      assert_match "#{program} #{version} (commit ", shell_output("#{bin}/#{program} --version")
    end
    assert_match "cardano-node", shell_output("#{libexec}/bin/cardano-node --version")
    assert_predicate libexec/"share/plutus.json", :exist?
    assert_equal version.to_s, (libexec/"share/version.txt").read.strip
  end
end
