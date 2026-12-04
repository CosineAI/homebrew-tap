# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1577"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1577/cos-darwin-arm64.zip"
      sha256 "c96c60f9102b838603326d46019b6aa5213794233924c83fe875e5bbecc65552"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1577/cos-linux-amd64-glibc2.35.zip"
      sha256 "7afd6f9efc30d3ec5768f9553e5a52f90a4e67b4e2941aa4b1a391859382bd53"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1577/cos-linux-arm64.zip"
      sha256 "9a174d751652decdb1b157690602d84f639fa5d532bd167990385bbdb6967547"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
