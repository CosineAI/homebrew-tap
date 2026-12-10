# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.7/cos3_v3.0.0-beta.7_darwin_arm64.tar.gz"
      sha256 "5ee004efc1a6a08344ed3f5e9d042cac5b4f9447e6fc465e3379f02146eb9c25"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.7/cos3_v3.0.0-beta.7_darwin_amd64.tar.gz"
      sha256 "476caf397466387c0cbf73d7b99e8d7095faa003171e306f7479d7ee3e1b04a7"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.7/cos3_v3.0.0-beta.7_linux_arm64.tar.gz"
      sha256 "7603e2e1555da1343807fbf4bffeef0e113ef8e63ff8628a9119419c1d64a3f2"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.7/cos3_v3.0.0-beta.7_linux_amd64.tar.gz"
      sha256 "9713c81b2f6c9aa10eb4a943d64af4aafc62bece72346604ce9aba5e999cde45"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
