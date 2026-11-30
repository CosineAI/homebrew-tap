# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1528"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1528/cos-darwin-arm64.zip"
      sha256 "918aecd78d4e90f49708fb1c9f515ccdd1c8d455cd1463e7c0f7bd7cbc4cbd92"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1528/cos-linux-amd64-glibc2.35.zip"
      sha256 "65f32d5de0f1fb71ea146d76c36bf4930e21f5763924a548c5820d286b8380d7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1528/cos-linux-arm64.zip"
      sha256 "fb20a164d23b51963a12ee72051e18b0204995ab73d84a66cac021b1875b72d8"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
