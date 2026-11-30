# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1540"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1540/cos-darwin-arm64.zip"
      sha256 "b78c98dbc48fd5749078d4bba10f630e8d98f1d0557c6499dc190e06b6a60308"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1540/cos-linux-amd64-glibc2.35.zip"
      sha256 "a2f16c1b88125cacedfebfb83cd502fb27450983669cbd27c93503152f05eaa7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1540/cos-linux-arm64.zip"
      sha256 "08a723e9dc2a17b3c5e93d5ac0bdd6ff9a5201386bf89b4ab7113d7a899d8bd6"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
