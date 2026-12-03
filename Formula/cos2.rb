# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1558"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1558/cos-darwin-arm64.zip"
      sha256 "1ecbc578f91e6026d7cdf04669c52af31d6e209cfa788da248f40f31b3a94f5d"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1558/cos-linux-amd64-glibc2.35.zip"
      sha256 "798b3ae2087f21e60cc028d03db8c55acd871cc1f43f233462ed0e9d854857bb"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1558/cos-linux-arm64.zip"
      sha256 "c90d70431dfba194ed082ab9ef40a3c5e66f4284609ad9c4a8612c9383f337d5"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
