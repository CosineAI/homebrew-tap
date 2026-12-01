# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1546"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1546/cos-darwin-arm64.zip"
      sha256 "e7216d6c2b8f0749d03a27b423cc1eff34d9ca6c84a65891315886b349c9620f"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1546/cos-linux-amd64-glibc2.35.zip"
      sha256 "c232716e2f1e949a857709b46fb1b646311b8f8e7b5b598ce777eab80fe324df"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1546/cos-linux-arm64.zip"
      sha256 "a673982368c049fa31b976760dfa7f0c2db09af19eac49a528979d2fa4cd0bc2"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
