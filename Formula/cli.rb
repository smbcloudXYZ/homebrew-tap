# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.2.5'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.5/smb-macos-arm64.tar.gz'
      sha256 'd137d7c17114b79de24c7ab140255e84054b206781e5c1580110d76bb71bff76'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.5/smb-macos-amd64.tar.gz'
      sha256 'dc787a603136b42e1de3ca9a17f44405d94a5b0a4b19f0fae2c21b40a1953836'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
