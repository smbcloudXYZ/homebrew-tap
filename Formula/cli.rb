# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.4.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.4.0/smb-macos-arm64.tar.gz'
      sha256 'e28d935c5e62f792e7bcec8107b5c4d7e588a8031406c8763638f2ce98db5983'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.4.0/smb-macos-amd64.tar.gz'
      sha256 'f73a90abb35e85d611a2f9765fdce4a942f599cb11d9ac69769e7a3e19a5b3d4'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
