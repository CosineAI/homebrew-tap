# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1628"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1628/cos-darwin-arm64.zip"
      sha256 "b8d5f7c11ca04320b00337c4b9499024bb4270dfac610feaba9ffe3e9ccf5a23"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1628/cos-linux-amd64-glibc2.35.zip"
      sha256 "6a8d3f4bb9e287eb10e59549dfa0d9d0fd14f0fd7283d1507910c2afb5bb8c47"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1628/cos-linux-arm64.zip"
      sha256 "43c4b6d3987b24874e8daf2bfe9cb186b67c2f37e1a65b86320b2c9ae0091ca4"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
