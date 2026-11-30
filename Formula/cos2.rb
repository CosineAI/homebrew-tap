# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1537"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1537/cos-darwin-arm64.zip"
      sha256 "b4cb6103416d9534560e9ab59ddcfe79e29112ecc385752ad841f413b367f8eb"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1537/cos-linux-amd64-glibc2.35.zip"
      sha256 "8c34315bb6044bf2ec19c069ff749c22b9d3b2ffca48bea5058d70e708d66df0"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1537/cos-linux-arm64.zip"
      sha256 "5ae17ca158a43fbea9e4ed59b0a476e700c748c8888399b92aecf17b94c6a2ea"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
