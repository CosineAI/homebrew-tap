# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1581"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1581/cos-darwin-arm64.zip"
      sha256 "9bc518445d79fb1bcbb4ffd14f95b268fc204ed7193612e797a65ee8525388bd"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1581/cos-linux-amd64-glibc2.35.zip"
      sha256 "78d28f34032acd5ab86c4ebdfb20c87726709ce59b2ca7ef0d343e5ed6d7be60"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1581/cos-linux-arm64.zip"
      sha256 "d7cf669956ea1da452f8b296c3462868e4a914b7b06d2dc7f20ccb50a3805bcd"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
