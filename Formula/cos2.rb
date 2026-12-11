# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1606"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1606/cos-darwin-arm64.zip"
      sha256 "eb80540e0aff1063fb7332c86658f2920004b1520598a75024caeca853578182"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1606/cos-linux-amd64-glibc2.35.zip"
      sha256 "93f521c589f5130469f5b40afd340917f4d9f282bed1eaedfb8fb2f354e7debe"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1606/cos-linux-arm64.zip"
      sha256 "ba383aed460ae2f1a23348034bf990e80f5f41980e248c12fa70f3bb33326d89"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
