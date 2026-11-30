# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1534"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1534/cos-darwin-arm64.zip"
      sha256 "32c4646f57677dde8b8443e6ee4deeb8446747dfbc32c7817295298b8ee37387"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1534/cos-linux-amd64-glibc2.35.zip"
      sha256 "ea601972dcd02cd36fb4f3daadcf56d3c8e99293904c82312d55a12321929411"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1534/cos-linux-arm64.zip"
      sha256 "f69ff068d7f7f7626831177716bc5b18113e71de23c0465b79e54927d96f6c93"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
