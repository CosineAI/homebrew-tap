# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1587"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1587/cos-darwin-arm64.zip"
      sha256 "92cd250f2d8717eb8901aee7905b9293a493fa82a50e97413992e392c49ba1a5"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1587/cos-linux-amd64-glibc2.35.zip"
      sha256 "eb3f2a096964212c1aef651763dd5b3bba056c72c75f7da645330473ed811ac0"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1587/cos-linux-arm64.zip"
      sha256 "7d65cc31e31e6c7ed8da6907a7c706bc6d80d710d26991c18c12bbf91f21dcb4"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
