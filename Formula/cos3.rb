# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.2/cos3_v3.0.0-beta.2_darwin_arm64.tar.gz"
      sha256 "91124c8fcc8576b7ba22187fc0e76e99cc39b4c7e443c5f48ef3a7cf3c2a7284"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.2/cos3_v3.0.0-beta.2_darwin_amd64.tar.gz"
      sha256 "1062744191269970eebd9e49053161a553cc788381fa3a8eb61c8348c3f38481"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.2/cos3_v3.0.0-beta.2_linux_arm64.tar.gz"
      sha256 "28553102289533ed56fa431f7633139f1f64cd159b2abfbaa86397609107c2bf"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.2/cos3_v3.0.0-beta.2_linux_amd64.tar.gz"
      sha256 "4469be9169cc0fc5997ba6cf81b48996d7136a0c9082cafbe652984c7145affa"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
