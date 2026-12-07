# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1593"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1593/cos-darwin-arm64.zip"
      sha256 "7643fd5e9f029e0cf9ddb4d756f27400dfa208a795aab0c65221cd7175d1d632"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1593/cos-linux-amd64-glibc2.35.zip"
      sha256 "1ba49f8f35778625d0c8eb1e7759c6508c490a097af6c4207852008dc0b76d1c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1593/cos-linux-arm64.zip"
      sha256 "5b829252880554fc595be181fe4554b4f1560f00681e077a84ef6b124677947e"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
