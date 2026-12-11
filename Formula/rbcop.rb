class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.4.0/rbcop-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "8982f9c0a4014ff2f7489857ce80786a03e0d48205a506d23c8c94af2769579a"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.4.0/rbcop-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "8be5e5006511ff49f0fd0dea4b9a794c2a9d8c07110a54d2cc04f216f77fd9bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.4.0/rbcop-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4711ad22e0e5c5b7260efc93644c0508ca734a5c7171ec87d2fa63d83334364e"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.4.0/rbcop-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ea7ee0c4d14b145bed632461e28fc32f3a2ca8e21c0e0832f4e2181f77c3208"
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
