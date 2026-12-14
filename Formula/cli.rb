# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.5.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.5.0/smb-macos-arm64.tar.gz'
      sha256 '1d6ee470f2cc759c7343afe959a264dc1e5ad1185855139a52a0b1b60ad2d6a1'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.5.0/smb-macos-amd64.tar.gz'
      sha256 '4432355fb7540b98d5364d7f88b5edb1c279fb894f967c3a73d1b6f7b6a2c22e'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
