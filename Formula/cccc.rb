class Cccc < Formula
  desc "Measure Cognitive and Cyclomatic Complexity of source code"
  homepage "https://github.com/moznion/cccc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.13.0/cccc-v1.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "67ca687e9013e0ddc34bdf3bb217ff6cb925c7a8d899b1f948665936048f0fa5"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.13.0/cccc-v1.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "5fcb69e3ad3931470f9b979282b598bb907e56d283f54f33e46762b1bdd5a4b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.13.0/cccc-v1.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62d22db7af381fd9708efbe4b9048a479fbebc3439a2842bd21848de4100cbf8"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.13.0/cccc-v1.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14100734592643d6cb37fbdb839cc4f055c37012e7d9bc0a0cadcc0b2d2ea66d"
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
