class Shert < Formula
  desc "Build and run native OCI workloads on Apple Silicon"
  homepage "https://github.com/VachaganGrigoryan/shert"
  url "https://github.com/VachaganGrigoryan/shert/releases/download/macos-preview-2/shert-0.1.0-macos-arm64.tar.gz"
  version "0.1.0-preview.2"
  sha256 "13e29cde90b0a3dd101d4c901e35891fb692372b4fc5629bb7d4e85696938f2b"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "shert", "shert-frontend"
    pkgshare.install "LICENSE", "INSTALL-MACOS.md"
  end

  def caveats
    <<~EOS
      Enable the Apple Silicon developer preview in your shell with

        export SHERT_EXPERIMENTAL_DARWIN=1
        shert doctor

      The preview has been verified on macOS 27.2.1.
    EOS
  end

  test do
    assert_equal "shert 0.1.0", shell_output("#{bin}/shert version").strip
    request = '{"version":4,"operation":"parse","recipe":"FROM scratch\n","platform":"darwin/arm64"}'
    assert_match '"base":"scratch"', pipe_output("#{bin}/shert-frontend", request, 0)
  end
end
