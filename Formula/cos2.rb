# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1536"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1536/cos-darwin-arm64.zip"
      sha256 "fd187bceb664f5ae978635212f997ab3c3a0e8f4708a0d5acfefbffc8643bc1c"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1536/cos-linux-amd64-glibc2.35.zip"
      sha256 "1ed961785614b8102a728aad7f822b0782af23e1e5ac50fbd90216a27cc42cf9"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1536/cos-linux-arm64.zip"
      sha256 "b0fd1cf26c77eeeee3badaf286fcf2d8dfb8b819fb2eb8d6990006a7a60a93af"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
