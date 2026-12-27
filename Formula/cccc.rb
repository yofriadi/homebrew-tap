class Cccc < Formula
  desc "Measure Cognitive and Cyclomatic Complexity of source code"
  homepage "https://github.com/moznion/cccc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.11.1/cccc-v1.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "6067f0a311f8628f68203b7c725a06265b0a394ac7ad0d3665febca1817e88b3"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.11.1/cccc-v1.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "6a0ac54010d05275bd5a346f2da18a8504f498d65d4bb209470ce645a53485ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moznion/cccc/releases/download/v1.11.1/cccc-v1.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4338fcd28a779338f7963274d624f03914b6654a4afc5006a265430abd154c1"
    end
    on_intel do
      url "https://github.com/moznion/cccc/releases/download/v1.11.1/cccc-v1.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33bdb3d401b8145d0baaf4d360667671df3ed9f1af578d6c177ee28ae1cf4049"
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
