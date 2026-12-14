# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1615"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1615/cos-darwin-arm64.zip"
      sha256 "1f53d48f699eda3ea8f103f650115e274f6e8abb76cdfd400db9b2cb26fdd822"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1615/cos-linux-amd64-glibc2.35.zip"
      sha256 "ee2e98a9f25a8d2a517f852ef6330f9ea4faa2fbf97bbaf877a1847a36b61093"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1615/cos-linux-arm64.zip"
      sha256 "e4abcbdc809c6912e18d8b738e9fa94de3040e0f1f3cb721d129524ff83e366b"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
