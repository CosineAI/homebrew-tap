# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1530"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1530/cos-darwin-arm64.zip"
      sha256 "aca4f0abe0eaefdf9055b11b71ac385bcba9eb98954cb4a9849d6c392616d9ed"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1530/cos-linux-amd64-glibc2.35.zip"
      sha256 "acbdf6bcf69dd19003322dc685b98617cb1d41152f5a4250a0bb04e1c0154bf7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1530/cos-linux-arm64.zip"
      sha256 "a8f79b3208e909279dfb54e551b073dd29026a81d80c1f1839293e56f41ab9f2"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
