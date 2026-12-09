# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.5/cos3_v3.0.0-beta.5_darwin_arm64.tar.gz"
      sha256 "d63a0be13d2254c7841b3772728447a34994afb2549592835e216fa329b110e3"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.5/cos3_v3.0.0-beta.5_darwin_amd64.tar.gz"
      sha256 "e72511aad9a85c4082bca645f9baabf0c8a5fd2b250df1ea2c0d083bd050b66f"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.5/cos3_v3.0.0-beta.5_linux_arm64.tar.gz"
      sha256 "35a04627a4548370e579aa7bee0d39d34883fc1ec439a44155b35218e73c719d"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.5/cos3_v3.0.0-beta.5_linux_amd64.tar.gz"
      sha256 "3471abfcf2957813187bf65855117378084420abe8692c902f15ada011a4da26"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
