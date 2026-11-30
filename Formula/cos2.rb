# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1531"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1531/cos-darwin-arm64.zip"
      sha256 "0e7960199e7074447a2c1d5793a47cd44eaad81d7ce855961263a278edefa0c0"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1531/cos-linux-amd64-glibc2.35.zip"
      sha256 "d59cf59ede2204241e33b8847bbcb0f8e32aad00cbffdc6bf4e7cb32aa09203c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1531/cos-linux-arm64.zip"
      sha256 "b933bdcbc42283e88d2b9bf9c144d6f1bc899cd49e53a34847d58106bb8ae0a8"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
