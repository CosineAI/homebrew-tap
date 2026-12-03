# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1556"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1556/cos-darwin-arm64.zip"
      sha256 "457a698ccf4a81ac0dc825cd7db2a75f253974e2773ebc3480052eb9fe39c1ba"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1556/cos-linux-amd64-glibc2.35.zip"
      sha256 "2866902483453740ef6e8e30cb397b5672f1930fe0400e106918e49787b43447"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1556/cos-linux-arm64.zip"
      sha256 "3320e8fa805fba76dd1b7632f0ee6d3afd0a40fa066dae904c52ef36c0962c24"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
