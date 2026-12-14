# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1608"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1608/cos-darwin-arm64.zip"
      sha256 "2151aa7f88ea127826e74180e57d26fe4b33676d2cd7fe28ba51d5d3faaaebf3"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1608/cos-linux-amd64-glibc2.35.zip"
      sha256 "25f04248b005f08d8ed178e6132bc54d2854bc8e6b6777bd058011f24dec0ea2"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1608/cos-linux-arm64.zip"
      sha256 "c9337a939c3680a1545c6f790e7d2777ee49ffcbe59580f3f2d514eac03608bf"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
