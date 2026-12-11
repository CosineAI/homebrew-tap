# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1603"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1603/cos-darwin-arm64.zip"
      sha256 "3a8cde3b4e7c3085707efe5b5affc4df63ca6fd81f252e45433c99f3fa61c45c"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1603/cos-linux-amd64-glibc2.35.zip"
      sha256 "a081eb5e9c29996df634ea1a940f8511ac81680790e856e6c2230b2c2da67957"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1603/cos-linux-arm64.zip"
      sha256 "0f378bc7f9d5a85ecb2d694496f4a987e6340265745ff91414d66aaedb40e8fe"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
