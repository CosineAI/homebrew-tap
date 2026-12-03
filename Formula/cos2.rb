# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1564"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1564/cos-darwin-arm64.zip"
      sha256 "ba05ad3bf8535d9f52af7a7768b9ad99b147d115423ced775cccb7915a4c3a79"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1564/cos-linux-amd64-glibc2.35.zip"
      sha256 "ff42aa940d6aa33efcfeaf4c4e742fda733b3b7a4309b0b88e1d43571ea24a74"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1564/cos-linux-arm64.zip"
      sha256 "20f36e9c1fa99bde881eb84859167f05d007a0280d4b2512ece1921fdf62e07a"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
