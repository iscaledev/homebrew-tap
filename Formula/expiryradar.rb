# Written by the expiryradar release workflow; edits here are overwritten.
class Expiryradar < Formula
  desc "What expires in your AWS account, and when"
  homepage "https://github.com/iscaledev/expiryradar"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.3.tgz"
      sha256 "dbb76fe16940bdca8f7647973deedf41becd046fd89e891d4be9da2becb52f04"
      depends_on "node"
    end
    on_intel do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.3.tgz"
      sha256 "dbb76fe16940bdca8f7647973deedf41becd046fd89e891d4be9da2becb52f04"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.3/expiryradar-linux-arm64"
      sha256 "cea342635125224cc9d6f9b485a1aa00bd9631770edca2239221b451eb78a07f"
    end
    on_intel do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.3/expiryradar-linux-x64"
      sha256 "2e2efb54258941331bf25689b6566374d026f5a13daa40be6a616793e0432deb"
    end
  end

  def install
    if File.exist?("package.json")
      system "npm", "install", *std_npm_args
      bin.install_symlink libexec.glob("bin/*")
    else
      bin.install Dir["expiryradar-*"].first => "expiryradar"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/expiryradar --help")
  end
end
