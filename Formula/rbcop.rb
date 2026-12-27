class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.0/rbcop-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a802dab62fc497df358732665bf679cf48b2b5851dc1e34e08d2492e1161fb1a"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.0/rbcop-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "bde09f40128eaf35b8f60e094441fe462709cdca627b037a842f309ce350a0a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.0/rbcop-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c712b9a327384a5bad1e457a4579095aba61b998204cd2bbea9ae24ea79876f"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.0/rbcop-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d2c524ed6d1c2f80a4f8664369472fbe4f6088ce70be6832464fe60617f661b"
    end
  end

  def install
    bin.install "rbcop"
    prefix.install "LICENSE", "README.md", "licenses"
  end

  test do
    (testpath/"Gemfile").write ""
    (testpath/"a.rb").write "x = \"a\"\nputs x\n"
    assert_equal "1.93.0\n", shell_output("#{bin}/rbcop -v")
    assert_match "Style/StringLiterals", shell_output("#{bin}/rbcop -f e a.rb", 1)
  end
end
