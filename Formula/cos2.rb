# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1624"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1624/cos-darwin-arm64.zip"
      sha256 "49df87b6f6c9fe96832f96b4ac9be5e66ae919f17c25a01cedde48bb046755fc"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1624/cos-linux-amd64-glibc2.35.zip"
      sha256 "c982961a791c85e2d475eabe0075769b176d7ec9b5a9038672cf06df65c05723"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1624/cos-linux-arm64.zip"
      sha256 "88a9e70bc2fdf42af610bb3e4d1952321e7fd6d30bfde7cf7e244d76720c127f"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
