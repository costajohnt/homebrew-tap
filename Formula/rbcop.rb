class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.6.0/rbcop-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "23d14aa7e09e77f5d486e78b29bc134f129de7806df2aeb1d02aec714a374a55"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.6.0/rbcop-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c33abef4f053817aaff9a6744eee874534b88abbe7b5b776890fd3912a4758a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.6.0/rbcop-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bde1878d947dd6c3542c3d803a06ad22e5f192c99516e1d2c9973373bc0b2baa"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.6.0/rbcop-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04bbbc7b399160e7101b361aa9564cfd1ad7ee0344ba50d133db888a985356df"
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
