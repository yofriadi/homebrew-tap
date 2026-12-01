class Cccc < Formula
  desc "Measure Cognitive and Cyclomatic Complexity of source code"
  homepage "https://github.com/moznion/cccc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.10.2/cccc-v1.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "b4b4a3cedc74b6bb23bda7f07e6da2623ee7b233fdce316be7d3f9bb0909439f"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.10.2/cccc-v1.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "26bc81e20ca7dbcbded1ec8846b3df62f93a4d678d18291296af80421537619b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.10.2/cccc-v1.10.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c69475ddbc5bcde34d22ea6d44c724668581b72980a0281c60408e4019c34c4"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.10.2/cccc-v1.10.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "acb6affdb32aadb5ed99e9fabb93bde07e1ada88b9040fd8e199b8aa85d5ab3a"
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
