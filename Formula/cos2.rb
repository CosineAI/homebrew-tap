# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1619"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1619/cos-darwin-arm64.zip"
      sha256 "aa0dc00fb95c6dd52b06663930f737936e1b4e95a9cd03f24be7268b680937db"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1619/cos-linux-amd64-glibc2.35.zip"
      sha256 "32d0efc3540376ef423844b16b0d7d615a8f68b2faa85f9cb881339fedcc6cb7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1619/cos-linux-arm64.zip"
      sha256 "79d2e065eb4b75a087a0e6d12fe98f2395953cc7109ca5f507a7a8de5b89d803"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
