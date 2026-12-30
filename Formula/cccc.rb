class Cccc < Formula
  desc "Measure Cognitive and Cyclomatic Complexity of source code"
  homepage "https://github.com/moznion/cccc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.12.0/cccc-v1.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "b17ab4b7006c9555ab59e9cc4373ad4ccb92253401e62679bc651d32ef17bad5"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.12.0/cccc-v1.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "c978c22859ffde13bfaeb023bc38b2f20e50247daa5300d7d295a27f7228ccdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.12.0/cccc-v1.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4fdf701b656d213f0c5d18e5d7dd5ed6dc7e31c7f37a349ebc835ff906586973"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.12.0/cccc-v1.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "550602b08f0fa5988b7ec90174e148afb6e38d758aa5de9b60b2938d187e8f40"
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
