# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1583"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1583/cos-darwin-arm64.zip"
      sha256 "4fa83356ee7cd00b321c8fb4827e66f6c8685a1b3e7ee654549789a8ada3a2e5"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1583/cos-linux-amd64-glibc2.35.zip"
      sha256 "8ea13255fa82f202e0cc9e4baf41180436825fa2541eb53861d153255c3d3b8b"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1583/cos-linux-arm64.zip"
      sha256 "7587546d94475433936f9e8649b0406207c5921a5524a409712b57afc5e63660"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
