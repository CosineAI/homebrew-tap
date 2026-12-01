# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1552"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1552/cos-darwin-arm64.zip"
      sha256 "43d0236c1e46225be338f0552c0cb66d43aca49407d07153f8617707c11e0b27"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1552/cos-linux-amd64-glibc2.35.zip"
      sha256 "720367eb7d87296f16eb6ee0e216803d93f1b8750daf05a0cf34e06adac878dc"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1552/cos-linux-arm64.zip"
      sha256 "f0bf5cff84e7b9b8f0fbe217dfad80e5d50c5110f50ae4a2fc0013336bff36ad"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
