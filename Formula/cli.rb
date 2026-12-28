# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.10.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.10.0/smb-macos-arm64.tar.gz'
      sha256 'e87dc1578beb9e1cc8cf3800f6183e6a00c73c1b1ba3b781a20213dbc74d9d91'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.10.0/smb-macos-amd64.tar.gz'
      sha256 '6e7496cab88d5846e608ce5ec828c7fbb52d83be47fdb4ba94ed1d25eabb6e2b'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
