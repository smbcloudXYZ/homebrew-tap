# frozen_string_literal: true

# Homebrew formula for smbcloud-ascapi (`asc` binary).
class Ascapi < Formula
  desc 'App Store Connect, Google Play, Microsoft Store and AppGallery from the terminal and MCP'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-ascapi'
  version '0.7.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-ascapi/releases/download/v0.7.0/asc-macos-arm64.tar.gz'
      sha256 'c42497c73ba46a96a45c6ae88593651b859686e49cd2459660697a7c0216fffc'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-ascapi/releases/download/v0.7.0/asc-macos-amd64.tar.gz'
      sha256 '642861f30ee76032706039a6b187d20871230f09248413bfcee463f1ec6c4db5'
    end
  end

  def install
    bin.install 'asc'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
