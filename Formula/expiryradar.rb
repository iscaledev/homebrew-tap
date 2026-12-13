# Written by the expiryradar release workflow; edits here are overwritten.
class Expiryradar < Formula
  desc "What expires in your AWS account, and when"
  homepage "https://github.com/iscaledev/expiryradar"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.2/expiryradar-darwin-arm64"
      sha256 "7d828fabadecb2fdebc115091b0be1076c17f1690cfb2719a20f428a5cf85b3a"
    end
    # No Intel Mac binary.
    on_intel do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.2.tgz"
      sha256 "f9f1226f9b1d0de30587280c430494f5fdf1c9d8ad7c3b86895bedb2086ec757"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.2/expiryradar-linux-arm64"
      sha256 "d80ebac04b434b569235df5e4d04a83b5ecf01d0d1b55bf495b8dd90f46a40ab"
    end
    on_intel do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.2/expiryradar-linux-x64"
      sha256 "f9f437bff6b36783ab3ca69f2ca6b80a4880c2c678222a9ed35f6159e2f7181d"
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
