# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1622"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1622/cos-darwin-arm64.zip"
      sha256 "ef46144567d63a08bf30bba1d6137703b6655d5027a6c903f7a1cda970e902c3"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1622/cos-linux-amd64-glibc2.35.zip"
      sha256 "4cfb60b4e49b9b42c60117684d467e79c97d0437ebd9a42dd5afb974ebc26def"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1622/cos-linux-arm64.zip"
      sha256 "59c2cf82df57f491f22908e8ad36c5ce89582b7219982299ae9a120324ca2c21"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
