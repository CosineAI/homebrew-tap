# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1575"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1575/cos-darwin-arm64.zip"
      sha256 "71411a7dbb9aa9ffd87db3738239ccf661784163c81e638929372f7b6ebad74d"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1575/cos-linux-amd64-glibc2.35.zip"
      sha256 "e2eeeb9aebfb2f1a4613fde8caaed95aa9ee98fa3d6cac84903adbf065f4c0c4"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1575/cos-linux-arm64.zip"
      sha256 "dd0d8579477fdc005c7c5ec3899f274c9ed75de1459c4e7a9dfae9126e4447c5"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
