# The Vex SDK: the vex command, its standard library, runtime and docs, and
# on Linux the C toolchain it builds programs with.
class Vex < Formula
  desc "Compiled, statically typed language for native programs"
  homepage "https://vexlang.web.app"
  version "0.2.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.2.0/vex-sdk-0.2.0-macos-arm64.tar.xz"
      sha256 "028c6eb856efb1811794b4b9de9cd74fc47d196a6075b420e8cdc02e52cce1da"
    end
    on_intel do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.2.0/vex-sdk-0.2.0-macos-x64.tar.xz"
      sha256 "e1960d254cd3b8b3670af6353e0aebc0fe1910cd402736ec1f13aa49c63ef968"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vex-language/vex-lang/releases/download/v0.2.0/vex-sdk-0.2.0-linux-x64.tar.xz"
      sha256 "6e413001ff64cfc00243e0d263ea01a43e0eddbfc874182e8e30bb392a3c39c6"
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
