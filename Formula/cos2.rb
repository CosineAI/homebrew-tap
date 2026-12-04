# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1570"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1570/cos-darwin-arm64.zip"
      sha256 "136d04e1db3a7f70262eea859ce3d2db9024f79291533e86834ec83bab7328ac"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1570/cos-linux-amd64-glibc2.35.zip"
      sha256 "3fb166cbc0648eda8d355bb9a2e50e3da9fa521cb8782db62d1fd41784ee0bf3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1570/cos-linux-arm64.zip"
      sha256 "bca3769ca96888906bc7007f8dff4c60a9d99f5a7909481e2fc819fa4b19f9b4"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
