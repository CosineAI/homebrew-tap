class CosBeta < Formula
  desc "Beta builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.35"
  license "Apache 2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.35/cos-darwin-arm64.zip"
      sha256 "4d4ca7991b3d985aecda45579b02535fe2d67183ee5aed7bf6dc1f7a471af59c"
      def install
        bin.install "cos" => "cos-beta"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.35/cos-linux-amd64-glibc2.35.zip"
      sha256 "5809da9bd2f7fc945ac934ca62971b0a715d787ea69ecaa0aa5cf659d34b41b4"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.35/cos-linux-arm64.zip"
      sha256 "85c22f073f7e714270a89b5552f65889488c1140b5bc10c600dda380e16aa057"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
  end
end
