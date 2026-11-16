# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.2.2'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.2/smb-macos-arm64.tar.gz'
      sha256 'bc9c3cd2f44306a1540167970814281e4c81517a45b62af437d94ef43ab4a00b'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.2/smb-macos-amd64.tar.gz'
      sha256 '9eb87570be9f5aca0ef78535e1ee12c37c118ab9a28236a0d8ad7665544b46e7'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
