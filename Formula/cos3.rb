# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.10/cos3_v3.0.0-beta.10_darwin_arm64.tar.gz"
      sha256 "f060666c0067d23620cafdd43fcd7ccbd9da282080ea109bba0697f025f3643b"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.10/cos3_v3.0.0-beta.10_darwin_amd64.tar.gz"
      sha256 "34cdc8d60420461879b9c69269f2dbae422f25fe5a238ae8c8f2be13a9aacadd"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.10/cos3_v3.0.0-beta.10_linux_arm64.tar.gz"
      sha256 "ecf301391e35e5145635719f86d5def54c67497ba6d2b3663dec6f0222aae52d"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.10/cos3_v3.0.0-beta.10_linux_amd64.tar.gz"
      sha256 "9950fb441fff17676ce31e88cbbfd492320e2f4bf05df1104d6af425f2c8e44f"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
