# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1559"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1559/cos-darwin-arm64.zip"
      sha256 "5f5aa3d7cf914cf1cdae71c26c566c3761a74d2d1e881b981057bf625afec904"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1559/cos-linux-amd64-glibc2.35.zip"
      sha256 "c354ee45820059b9a9babf9174de98ae2be33eb234b7cf7bbdbf0f93b8cf3e5b"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1559/cos-linux-arm64.zip"
      sha256 "6fc474a17d87e056e21931641cad2afffafa0042eb224d2d41d06abc9cef950c"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
