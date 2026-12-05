# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.3.1'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.1/smb-macos-arm64.tar.gz'
      sha256 '7c8d317cdfe0f4793878faa5d924e551e866b0ab9528bf2c0c4e623a8049d211'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.3.1/smb-macos-amd64.tar.gz'
      sha256 '21c13a754ce1a3fcf36534d7dc93c429f1fd2e8adc056de3c167aeecf4b5fe6e'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
