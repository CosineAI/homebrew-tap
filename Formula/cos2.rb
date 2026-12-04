# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1584"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1584/cos-darwin-arm64.zip"
      sha256 "3c3764292c4584234cd822c775c941ad270833f5af668ded94455f9a3a936166"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1584/cos-linux-amd64-glibc2.35.zip"
      sha256 "6345752b78938b02ab932f229318ffe0dde904a95cc21e06b8595f69b85f0d2b"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1584/cos-linux-arm64.zip"
      sha256 "aa02675f5bf6727dd279cfda23dc8c17fb6e9d61829573216fbc0d2f8149fe38"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
