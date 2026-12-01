# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1549"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1549/cos-darwin-arm64.zip"
      sha256 "b93ca6fb594c25996e1e52db117c3d5c3774a7e44c5852515d30347d5825ece3"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1549/cos-linux-amd64-glibc2.35.zip"
      sha256 "9f880a3c4e9e18a55b595edd1cf0b8f14eefb2e70401e6bb7d3350f34c4246ef"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1549/cos-linux-arm64.zip"
      sha256 "b51114c7370f18806608a728aefec44f17dc54d2249348cb68b228673844b046"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
