# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1605"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1605/cos-darwin-arm64.zip"
      sha256 "dfcbaba6043d40514535b97229bc0b998b328321e5a02ff094c452466de0dd88"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1605/cos-linux-amd64-glibc2.35.zip"
      sha256 "798780c1036c5cafe9b0b96485910cfd111d31fc8eeef180999bc926f34db241"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1605/cos-linux-arm64.zip"
      sha256 "9257a1e6218a7bb243af9a473243f8f931f996c07f31264920c02226ceac09a8"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
