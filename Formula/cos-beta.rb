class CosBeta < Formula
  desc "Beta builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.39"
  license "Apache 2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.39/cos-darwin-arm64.zip"
      sha256 "19e4acfde50593441d40036f2e11aba42a5f5a899f5cc7954af8d0a9bf42ca48"
      def install
        bin.install "cos" => "cos-beta"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.39/cos-linux-amd64-glibc2.35.zip"
      sha256 "33702b10c9d92be1a7df765901f0c5b788d30d8ccc1343e382f3bfab2c3ceef0"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.39/cos-linux-arm64.zip"
      sha256 "70544f1196d41dedb4d3dad3a085cb9894fa26affa8625c4ededc93c4fe946a4"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
  end
end
