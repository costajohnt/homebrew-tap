class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.10.0/rbcop-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "526b5c6fc32201fa7c08b24da7577d3a55b473705668df66adc5b9687ee5540f"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.10.0/rbcop-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "7f7b5e9bed9865955455d065d3048360917e2626de2534c1c96dde395e0b160e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.10.0/rbcop-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b6a5945033751331f982674b11e6297f3e05acf3df805fd6a4ce20e1be82089"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.10.0/rbcop-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c57e7411cdadaae21a25adde5a5cbd6613132248c03af2b7cfead4576a24ed3d"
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
