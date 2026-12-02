# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.3.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.0/smb-macos-arm64.tar.gz'
      sha256 'dbacf841fc29f7b35b387676db65b4fcdf1c4d7b720423e933151afa96ea099c'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.0/smb-macos-amd64.tar.gz'
      sha256 '1003cba62fffa5f0d1d1485342281b77adafbde13c3860e299be83b74eaa14e1'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
