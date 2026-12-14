# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1614"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1614/cos-darwin-arm64.zip"
      sha256 "a6f298895c61c406aa1c1557ef86fa8f08f0d1ff76d88266f2c54614861bf079"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1614/cos-linux-amd64-glibc2.35.zip"
      sha256 "0e197f510e92bd8f6d61e8f2f77da8dcd4c17a15c050d3c09c4246b568fb2e91"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1614/cos-linux-arm64.zip"
      sha256 "2efe73e9e7671e1ca7c2ef2419d73b9be78708b3f327580cdaba8543bbc38a03"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
