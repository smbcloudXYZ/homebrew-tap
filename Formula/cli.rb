# frozen_string_literal: true

# Homebrew formula for the smbCloud CLI (`smb` binary).
class Cli < Formula
  desc 'smbCloud command line interface'
  homepage 'https://github.com/smbcloudXYZ/smbcloud-cli'
  version '1.11.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.11.0/smb-macos-arm64.tar.gz'
      sha256 'e57cebdcd597c6d8db7371b55ff303c911b72c0d156ed462449451f1c52541b4'
    end
    on_intel do
      url 'https://github.com/smbcloudXYZ/smbcloud-cli/releases/download/v1.11.0/smb-macos-amd64.tar.gz'
      sha256 'b17f2bd3b3ee1dabc7e999c8d8875bfd62686f3365c90f79789f4f7706b10ab3'
    end
  end

  def install
    bin.install 'smb'
  end

  test do
    system "#{bin}/smb", '--help'
  end
end
