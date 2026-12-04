# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1576"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1576/cos-darwin-arm64.zip"
      sha256 "e70ae521311ad11e49b47281edf915fc6d1e6e7dfcb13e586a1236f6f49a4b25"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1576/cos-linux-amd64-glibc2.35.zip"
      sha256 "d865e4ddb96a7cebb471d3a36a15cc6e5a836621272d6b46277181d1b3e1551d"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1576/cos-linux-arm64.zip"
      sha256 "7fd624d3b55c05f75e709c08415476df11357e1c807595d59928a326be6af1fc"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
