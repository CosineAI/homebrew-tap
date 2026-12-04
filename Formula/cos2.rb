# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1574"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1574/cos-darwin-arm64.zip"
      sha256 "299afc57d86d895f0920f753933eb37d31da820b4c9555fe4cb08515dd994abd"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1574/cos-linux-amd64-glibc2.35.zip"
      sha256 "e306d8186f325ec3462a1bfdf3756d26471dc2078c9266f06cc4580d03297616"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1574/cos-linux-arm64.zip"
      sha256 "08e87a1ced299cf08dbed25381d1aaf5c7c1ee885c730dee3861f9083977aac7"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
