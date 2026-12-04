# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1571"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1571/cos-darwin-arm64.zip"
      sha256 "6622a9085b01de84ce7288fe73b9a800256f05e6c245184bbaec8bf5c591c4b5"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1571/cos-linux-amd64-glibc2.35.zip"
      sha256 "bf013c1bf54e36578fe6cdae43a3abeaf38645dad6c48c99782e6a791e6aed2c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1571/cos-linux-arm64.zip"
      sha256 "a10adfeba2dbfcfd291051e422dffbcd1ae123a6644364e33b20fa727000f110"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
