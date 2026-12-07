# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.3.2'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.2/smb-macos-arm64.tar.gz'
      sha256 '2675b3cf62a2f0d3e1d78c423bba73dadf8b191211ba97e80d94d7f0d7321def'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.2/smb-macos-amd64.tar.gz'
      sha256 '1b01a8dc08c0f1e4b0f607d63388c99faf5f071adc2218ec41a9f7184f50dc24'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
