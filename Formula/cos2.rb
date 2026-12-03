# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1567"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1567/cos-darwin-arm64.zip"
      sha256 "4f57ca58296e6543c009fabeebdbb9607e744860cda0ee1fd868b78c21cae34d"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1567/cos-linux-amd64-glibc2.35.zip"
      sha256 "68a1000fb37877635089b9b18ee1defbc9aba5f3ff26e59976883cfdbb6c3cfe"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1567/cos-linux-arm64.zip"
      sha256 "9dceed2ce640350362ac33e7e0338a6a1c2ed480f4492814b82e1a89d4d98f24"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
