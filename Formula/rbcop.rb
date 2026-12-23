class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.5.0/rbcop-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "31a7c8b63a4c5cb9291692a5d5d9fc79dca515c2bfaf0e9098dd06e5e6e6f1bb"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.5.0/rbcop-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "f354f51c3ba2fe0ff250cfa6e7f7ce8c28fefc235e28e11d512af0f772b1e4a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.5.0/rbcop-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "623cf31d0da9e2f5e4ac136a421e56e9e307107712114c256d862f6b8239e0db"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.5.0/rbcop-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96cbe319c6e37ae0bb90d8d73b086c4170928130d9f93785a3d613ab67e216aa"
    end
  end

  def install
    bin.install "rbcop"
    prefix.install "LICENSE", "README.md", "licenses"
  end

  test do
    (testpath/"Gemfile").write ""
    (testpath/"a.rb").write "x = \"a\"\nputs x\n"
    assert_equal "1.92.2\n", shell_output("#{bin}/rbcop -v")
    assert_match "Style/StringLiterals", shell_output("#{bin}/rbcop -f e a.rb", 1)
  end
end
