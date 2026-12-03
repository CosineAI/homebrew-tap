# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1565"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1565/cos-darwin-arm64.zip"
      sha256 "06e43d9fdaac55f21f7a9027545ad7ac2f5cae3a86dcb9d7bf10c2883245888e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1565/cos-linux-amd64-glibc2.35.zip"
      sha256 "6a8968e8aa6a8456e1f4160ad1e096d305cc314cf5ee40ce2046a6cab91cdbb9"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1565/cos-linux-arm64.zip"
      sha256 "913d662a95ea08774f2cd772fea763775c7c69483e9fb2a39a90c040ee63ce10"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
