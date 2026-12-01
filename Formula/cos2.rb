# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1542"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1542/cos-darwin-arm64.zip"
      sha256 "3d9f168fbc944caab232e1e0cc67335e5ce6401b080e8c5e75881e3dff6eeb2c"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1542/cos-linux-amd64-glibc2.35.zip"
      sha256 "5ed50078e663bb9ab7867ca29889aa7744db3d0b401088249a2f98077b3de6d3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1542/cos-linux-arm64.zip"
      sha256 "a9a11920901ffbd0f8b48370581e40a3d658585c01fa8eb9c5556668213dab1c"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
