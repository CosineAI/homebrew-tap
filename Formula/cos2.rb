# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1561"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1561/cos-darwin-arm64.zip"
      sha256 "679ffd106a336d7253835a1e365665f7a61a9e40e31a94f667f02025df126719"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1561/cos-linux-amd64-glibc2.35.zip"
      sha256 "ab624496b5c7545f8150f1a2e28b79d1a48fbd303843a1ac7d790e0c140f3897"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1561/cos-linux-arm64.zip"
      sha256 "7a6e007545f893dacbcf32f248450910a08fcd6cff8d8322e4d641b433448892"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
