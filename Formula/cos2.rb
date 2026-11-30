# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1529"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1529/cos-darwin-arm64.zip"
      sha256 "8812fa8d71a5590eca5333ffbd29eacb0d9bb55b108d5c465c552db3c0b50a04"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1529/cos-linux-amd64-glibc2.35.zip"
      sha256 "32fbccccba9e1f740ecb5a585d161720b5621e04e5ef2003184c00b193df9dd3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1529/cos-linux-arm64.zip"
      sha256 "8cdcbac2a748defc8c7ed43a475e017600825de5d92fdc1ae6b0053f73987390"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
