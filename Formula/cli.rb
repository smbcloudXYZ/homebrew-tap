# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.4.1'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.4.1/smb-macos-arm64.tar.gz'
      sha256 '6d6d8821dee11844b9b2e22e85bcf7871abc3a4c7698f018ae21fa95ecd7fbc0'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.4.1/smb-macos-amd64.tar.gz'
      sha256 'eb5f4881b7824f224d305dacc0fc0a0c797306df1316bfb1efc5bfa794f8a3a8'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
