class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.1/rbcop-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "5c2a0a6036d9821a4197bd82f8ae669a7ced633c85f70d83f5c046107cdfc3b7"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.1/rbcop-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "6dd96e40f328a61d35aac6101d9e90c4822f5a4f03566c5148e7ec698d36ebba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.1/rbcop-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8128c328c0182ac926c6c36618327dac7952f42c09fdf16a24119a3f20856c75"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.8.1/rbcop-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28f27645752f3fabecd89d92f5f13faa8f06e08c2a31682c3bd221d4e6fa0a8c"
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
