# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.15/cos3_v3.0.0-beta.15_darwin_arm64.tar.gz"
      sha256 "bf6184e5758efd990e2478855f649f298223ee239051c17d039163a0a24991c2"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.15/cos3_v3.0.0-beta.15_darwin_amd64.tar.gz"
      sha256 "cbe7ea56c651d51567393accf4503d450d12818bae495a4893fde901c4a90f29"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.15/cos3_v3.0.0-beta.15_linux_arm64.tar.gz"
      sha256 "475e08a09c1aa3695057b6cf25fe4c16a1660c6b0db82c5a9bb1258349963595"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.15/cos3_v3.0.0-beta.15_linux_amd64.tar.gz"
      sha256 "4b016419e9e03bd6333df1157bbfb8218640018b5a43471c751b109ffa4cdc91"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
