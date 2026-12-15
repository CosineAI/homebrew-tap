# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.13/cos3_v3.0.0-beta.13_darwin_arm64.tar.gz"
      sha256 "6aa52fac353aef1bfc4a3f68425f07fbf986f4f40092e767317dae9b24947461"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.13/cos3_v3.0.0-beta.13_darwin_amd64.tar.gz"
      sha256 "e7771deccb0328ea9a629f22dd8d60e6f8d15ac6433dad2c242dfa90138a3b17"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.13/cos3_v3.0.0-beta.13_linux_arm64.tar.gz"
      sha256 "b8a5ae32bf75b86051da3469a50797631afea4155ce19e310d88fa833e2bdfff"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.13/cos3_v3.0.0-beta.13_linux_amd64.tar.gz"
      sha256 "11e9453a2289ddb0387f8b3532692fb343a814fc50808c4a905504fa5a6b803a"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
