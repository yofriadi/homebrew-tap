class Cccc < Formula
  desc "Measure Cognitive and Cyclomatic Complexity of source code"
  homepage "https://github.com/moznion/cccc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.10.3/cccc-v1.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "b47b524eca6a02dcf37b4dfc1ce44f78ab6c77f234389e895770feeadf7cdbb0"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.10.3/cccc-v1.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "de7aa2c48d507bfd0aea5031454a1d836289c136f53eb772d062068f1ca9def9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.10.3/cccc-v1.10.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cabfcb03e61482312f4d8ab5de553e258ec898ed44efcc121e1b9f6e5514d255"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.10.3/cccc-v1.10.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "97b2ff9b1233639478e839bbb3c6149a0d50b29c4514ee32c4efac8e5073154b"
    end
  end

  def install
    bin.install "cccc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cccc --version")
    (testpath/"test.rs").write <<~RUST
      fn main() {
        println!("hello");
      }
    RUST
    assert_match "cyclomatic", shell_output("#{bin}/cccc test.rs")
  end
end
