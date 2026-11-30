class CosBeta < Formula
  desc "Beta builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.34"
  license "Apache 2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.34/cos-darwin-arm64.zip"
      sha256 "aded037f3e773437e2aea7b61d80e44c652f6c35af5eedc308938c0adae354f8"
      def install
        bin.install "cos" => "cos-beta"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.34/cos-linux-amd64-glibc2.35.zip"
      sha256 "1dd051abd23477c42a3afed14400b4fcbd908d5a15e0e33d5c4ed066daf704e8"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.34/cos-linux-arm64.zip"
      sha256 "b297896dcd35157a5b19a4e349e990da4d897946975184670587173abc37dce8"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
  end
end
