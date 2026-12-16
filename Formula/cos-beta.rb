class CosBeta < Formula
  desc "Beta builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.37"
  license "Apache 2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.37/cos-darwin-arm64.zip"
      sha256 "2830084e30d289e7f1afba3406eee05659d876527f706ed09fad68422f2c3c7c"
      def install
        bin.install "cos" => "cos-beta"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.37/cos-linux-amd64-glibc2.35.zip"
      sha256 "80d4976719ea5d23b320bc86252902ecbc532b5b5234a0b2abaea73086ff4c61"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.37/cos-linux-arm64.zip"
      sha256 "b68175bd850e9622519cb02770d90d945a93654641aa230a9b9c93acc7f42e38"
      def install
        bin.install "cos" => "cos-beta"
      end
    end
  end
end
