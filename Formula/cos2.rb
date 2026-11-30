# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1532"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1532/cos-darwin-arm64.zip"
      sha256 "eb1b3eff9f52d4cc283f3bc22cdd9c14dcc333395820e975af6731ac3e64cf86"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1532/cos-linux-amd64-glibc2.35.zip"
      sha256 "8471d1bd02d92284c39bc6df4aa29fbbdf31b232ea3f1737ee45a45c6416cbe7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1532/cos-linux-arm64.zip"
      sha256 "c50ebcd0fd43f48e3fe40c02fab737d6d0015fe0b52a481d11fae5afd9d274a6"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
