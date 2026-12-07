# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1589"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1589/cos-darwin-arm64.zip"
      sha256 "4e14b80a29c234858b6f93ac7a5e4a170181ac857ba5e3454152444ddc5eb8f6"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1589/cos-linux-amd64-glibc2.35.zip"
      sha256 "c515a166e7261e5f59ec9441b6cce5b031bdd52cc8dfd06e1f06af543bacaf78"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1589/cos-linux-arm64.zip"
      sha256 "a41f29617c7768d4fbc1342a3b97f18f860d6af278531fb662635d6e8a870b1a"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
