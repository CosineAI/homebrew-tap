# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.6/cos3_v3.0.0-beta.6_darwin_arm64.tar.gz"
      sha256 "fb359031788771aff35094d396e40d95af619bd43c605b7b8302a2b2c3a8b3d9"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.6/cos3_v3.0.0-beta.6_darwin_amd64.tar.gz"
      sha256 "7284e116d20aa82da33ad1e74e9604ebde2cbe1abaef5dbcdb218e80036baee8"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.6/cos3_v3.0.0-beta.6_linux_arm64.tar.gz"
      sha256 "9dac7f6b5699e89fd3575c4078fdaa154004b187d2c414f34182a475be475ee2"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.6/cos3_v3.0.0-beta.6_linux_amd64.tar.gz"
      sha256 "eb8c2228ddba992ef05a5771be7afce8ea356f30a058ef3b87763ca0bb9417ce"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
