class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.11.0/rbcop-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "4eb188fc62c270632aff16f6c3be8c43f0fe7af59b1768f274819312b3b9fac9"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.11.0/rbcop-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "04b7b06ed30f5e8cf3547f7db4f53291f2a1220466722c0d3c320ada4fb2bd1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.11.0/rbcop-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9fc0f9eed6fc0f77d2092f3944913f2e48636366d3420c183609b1469817147"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.11.0/rbcop-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91bce1843c5b032588adcf6dbd7cb7c98838a59569e290a4c6700285d88852fe"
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
