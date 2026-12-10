# The Vex SDK: the vex command, its standard library, runtime and docs, and
# on Linux the C toolchain it builds programs with.
class Vex < Formula
  desc "Compiled, statically typed language for native programs"
  homepage "https://vexlang.org"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.3.1/vex-sdk-0.3.1-macos-arm64.tar.xz"
      sha256 "ec8b7c2df2e0ab52ab270ad24d8e67f3be6d3bcbeff5d5bbbf935c323eddb98a"
    end
    on_intel do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.3.1/vex-sdk-0.3.1-macos-x64.tar.xz"
      sha256 "006c0a62b1dd4f33d13e023bcb88395a9d913e21bbd116a4c5a0d2060460be76"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.3.1/vex-sdk-0.3.1-linux-x64.tar.xz"
      sha256 "a13ca1f000f3e21b6830593e4b799fa2aa494d2621e73b5cc3e767508057eb3a"
    end
    on_arm do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.3.1/vex-sdk-0.3.1-linux-arm64.tar.xz"
      sha256 "26b1b5eea1fc9624854afa9e534ac942751a167fc7ea40d9e89c50c2dae4810a"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/vex"
  end

  def caveats
    on_macos do
      <<~EOS
        Vex builds programs with Apple's Command Line Tools. If they're missing:
          xcode-select --install
        Check your setup with:
          vex doctor
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vex version")
    (testpath/"hello.vx").write <<~EOS
      fn main() {
          println("hello {1 + 2}")
      }
    EOS
    assert_equal "hello 3\n", shell_output("#{bin}/vex run #{testpath}/hello.vx")
  end
end
