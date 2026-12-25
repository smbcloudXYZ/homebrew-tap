# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.8.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.8.0/smb-macos-arm64.tar.gz'
      sha256 'df0ad1014a81216867b0f785b37120e859284854d3841118c26de63b38820bf1'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.8.0/smb-macos-amd64.tar.gz'
      sha256 '03c614cb6739a53d4d097d97979511c3695a847e81b78800fac23d0331cb412c'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
