# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1613"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1613/cos-darwin-arm64.zip"
      sha256 "6e5e773771f10da4056a99c38b839d4a7a52bdb4d8260cac2cf63c726504441b"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1613/cos-linux-amd64-glibc2.35.zip"
      sha256 "27e2987b597600ece295bb9eb2ce25274ba19c8a59cddba82e587dc663498e3b"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1613/cos-linux-arm64.zip"
      sha256 "9dd4b1db5baa6d5b850876cf408b64c2883602ab891c69d13436124924d2a3d0"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
