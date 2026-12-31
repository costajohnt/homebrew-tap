class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.9.0/rbcop-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "e4ba64de9a9ac99f8b26c58be65434240fd43eba97e6dd103803f88d8fd9e8ce"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.9.0/rbcop-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "3959be03fc09b24082e9cc25c3b49131655b086d7a0acea0d91b6669a5db48e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.9.0/rbcop-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6452a90a3134720dad4e4639419563abec9c062d4d0357b09ac651127b998755"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.9.0/rbcop-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2fb53bb7e02d0fec83981c724afe0966bdb35d84ce52354d5edf0a93e163dffc"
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
