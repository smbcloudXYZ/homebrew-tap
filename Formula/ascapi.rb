# frozen_string_literal: true

# Homebrew formula for smbcloud-ascapi (`asc` binary).
class Ascapi < Formula
  desc 'App Store Connect, Google Play, Microsoft Store and AppGallery from the terminal and MCP'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-ascapi'
  version '0.6.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-ascapi/releases/download/v0.6.0/asc-macos-arm64.tar.gz'
      sha256 '05ecea08217e7ba45b68d7ed4d571298ee7cb69950733dcec27a3355eaf3d57e'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-ascapi/releases/download/v0.6.0/asc-macos-amd64.tar.gz'
      sha256 '19441093b868acc9cda9a309b630232c7a7ac55438b913ecf9498801dcb7575e'
    end
  end

  def install
    bin.install 'asc'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
