class Rbcop < Formula
  desc "RuboCop reimplemented in Rust, aiming for byte-identical output"
  homepage "https://github.com/costajohnt/rbcop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.7.0/rbcop-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "880927e17ce96d574aaeac67288eaebaed85c1c16cf703003847a3e84cfb3462"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.7.0/rbcop-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "85c9f816bfe3d6d5009d8eecb5a2a9c1509b6a2a77a803f26e33e088e577c168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.7.0/rbcop-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67f2978a41109f80da8c4b16eda5257a9e50f3e84b17482fa15dcef3fe60a8f1"
    end
    on_intel do
      url "https://github.com/costajohnt/rbcop/releases/download/v0.7.0/rbcop-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4547a3861034bd19d5d23409739ffb31aa1e3b7d689f7a314335766597eb7de5"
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
