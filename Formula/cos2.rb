# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1617"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1617/cos-darwin-arm64.zip"
      sha256 "0b4fc67ab80bb1c9e163733a6791f2b78164ae783f77d1b3f9a151f4344f8607"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1617/cos-linux-amd64-glibc2.35.zip"
      sha256 "a11a18c7b287689753d4270f9ccfe6f7b67cbb2bd83d585db46b06e64f0be52e"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1617/cos-linux-arm64.zip"
      sha256 "67fc485660010c4a85ab833784c473e8c3af695a18cf7545bd85847dae05ff4d"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
