# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.6.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.6.0/smb-macos-arm64.tar.gz'
      sha256 '0f6c26962345a9c29b39029cc9b1ff6ec6c12d1d3a2f531552f5c9987986465a'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.6.0/smb-macos-amd64.tar.gz'
      sha256 'a267d301d0fd22dfe3859c0000605a48063fa47daf8403a9370a1e434235739a'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
