# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.2.3'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.3/smb-macos-arm64.tar.gz'
      sha256 'b92e3903927f26f3a91aa0659ba09c0618fa380aea0660b5d9873c1efb67bbdc'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.2.3/smb-macos-amd64.tar.gz'
      sha256 'c722f105909529647c89eb0235ba16afa43db68b45c8c7be4982f1102eafddaf'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
