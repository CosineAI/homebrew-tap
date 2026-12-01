# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1550"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1550/cos-darwin-arm64.zip"
      sha256 "62fe9e08848e385a92060afc0e1006b703bb406c86db04dcb3d0e9c29daa0557"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1550/cos-linux-amd64-glibc2.35.zip"
      sha256 "d09de158b955f23f463c40b342ff0044b30fdd99c5d9418d79fa940bc201268c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1550/cos-linux-arm64.zip"
      sha256 "f00209a2f061dcbfdeaadcd7f9fc0790767e81c19b00091f847bb548cabdde8a"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
