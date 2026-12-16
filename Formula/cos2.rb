# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1625"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1625/cos-darwin-arm64.zip"
      sha256 "518198855822986866818e612cf87c85d4fc489dda047bf951d391d9f4a29c8c"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1625/cos-linux-amd64-glibc2.35.zip"
      sha256 "eae9de89d393e4b776a2a5ba6c418439c83f6a051fc6e7da14350cfa372ab79a"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1625/cos-linux-arm64.zip"
      sha256 "d692d8bca658b31511b29c08c11f8b939daf1095e144966f505b84035278d797"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
