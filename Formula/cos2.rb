# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1555"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1555/cos-darwin-arm64.zip"
      sha256 "1595c96daf32a6b4209da07a5621e8773adac8dc24f209946899f38ef891e20f"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1555/cos-linux-amd64-glibc2.35.zip"
      sha256 "b6b4930a6e068bbff5a77cbe8cc04cdcef9a961393569703b409fcd88d79c418"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1555/cos-linux-arm64.zip"
      sha256 "a473b79b609e02b955707dcd7c65880ba6c63a1e686a12a970e5d731fd296b2b"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
