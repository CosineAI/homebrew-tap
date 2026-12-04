# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1580"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1580/cos-darwin-arm64.zip"
      sha256 "d5d95ea604cfe910ba1c4e336647494a2530701fe705e31ea097cd519b7d8460"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1580/cos-linux-amd64-glibc2.35.zip"
      sha256 "2cf1ce19adad13ffecd05a442b244750e3af01bca7523bdc58eb02870fca685a"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1580/cos-linux-arm64.zip"
      sha256 "2edd921d2e7dd1bfb14a38027fdede5f7a401f453eaa9fba48786dc92d291a77"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
