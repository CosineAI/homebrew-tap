# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1601"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1601/cos-darwin-arm64.zip"
      sha256 "15b72d1916a34384de08801e576a052facd9784f5776afa83f3160bb0a290ca0"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1601/cos-linux-amd64-glibc2.35.zip"
      sha256 "3f2ffeb203c3831da692870375f166d50726109e61320c12d42bde3308feddcb"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1601/cos-linux-arm64.zip"
      sha256 "6fb9013f856a97834c7f64990178af83d81ba3ee809eae9c62219bb91804ab0b"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
