# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1547"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1547/cos-darwin-arm64.zip"
      sha256 "c7a9a56136056ab7f9e650a019745631b2d5a3aad5164d7c8f3aa7221521dc0e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1547/cos-linux-amd64-glibc2.35.zip"
      sha256 "ffd049591f45d3df5739f639981537eb209cf31e7a9d6b3c3899f4332fee9c4c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1547/cos-linux-arm64.zip"
      sha256 "9ddc87b139eabfa03f14ddf0cfd766b7a156d186aa869ddfd4bfd0153737991c"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
