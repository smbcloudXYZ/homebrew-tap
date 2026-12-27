# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.9.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.9.0/smb-macos-arm64.tar.gz'
      sha256 'dae564d4d418a1e94d4cdf0b7097edf76b1ff44c46d864c3e9304b240b6c727a'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.9.0/smb-macos-amd64.tar.gz'
      sha256 '539fbb0d7aacb0a51ff0a07778bd76a319484b86b73d5ed83900ca21ee4d0c17'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
