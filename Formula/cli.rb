# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.8.1'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.8.1/smb-macos-arm64.tar.gz'
      sha256 '766d26c019fd29face69f80935ded962f4f1a84fa5b3ec78b0b13bdb740f25bc'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.8.1/smb-macos-amd64.tar.gz'
      sha256 '32a0bdb25e4bfa82695dee94efc9df2737e394e94c6a1b37fa83acce14f4be27'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
