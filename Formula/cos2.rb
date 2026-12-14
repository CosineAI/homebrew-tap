# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1611"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1611/cos-darwin-arm64.zip"
      sha256 "9713943d6988e9bede6caa8469d17804f723ae62890b11ce8e64050b64571436"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1611/cos-linux-amd64-glibc2.35.zip"
      sha256 "9e0b30ea2c7039bd0f99ab144e517bbb5edced624a3fc57f5d4aaa82bd1777b2"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1611/cos-linux-arm64.zip"
      sha256 "55f8aadf0f48efe7e7b7a7f0ced22fba83be18e50cd128da9c26f0627209b67d"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
