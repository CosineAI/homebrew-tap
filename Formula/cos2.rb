# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1579"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1579/cos-darwin-arm64.zip"
      sha256 "7c64891b39afa2dc4bfa574b3916e6ae6222fab4cad4f05723ddabd75f3a339a"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1579/cos-linux-amd64-glibc2.35.zip"
      sha256 "f1dce8723d05ebe6869ae6311e821278ad8c8f5abf63efd9fbbb72276f6f7e92"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1579/cos-linux-arm64.zip"
      sha256 "2fecccedbeb15583433bbb70c19e91fb6aa3511a6100ba0e08f844adbf7c236e"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
