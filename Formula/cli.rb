# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.7.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.7.0/smb-macos-arm64.tar.gz'
      sha256 '4012439e42803496e61d3ef928f26d7d4011b49a9a5aae32a9d937512173d8b2'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.7.0/smb-macos-amd64.tar.gz'
      sha256 '58a54054e58e98d765375a696e9ddd4b511a7f2f33183c8f75717d2b4f82fe89'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
