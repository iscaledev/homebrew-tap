# Written by the expiryradar release workflow; edits here are overwritten.
class Expiryradar < Formula
  desc "What expires in your AWS account, and when"
  homepage "https://github.com/iscaledev/expiryradar"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.1.1/expiryradar-darwin-arm64"
      sha256 "d4ec6d5732ab69eb6fc0aca73425fe2d004e22d5cfea9c04bdda0d42e06b1638"
    end
    # No Intel Mac binary: the npm package on Homebrew's node.
    on_intel do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.1.1.tgz"
      sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.1.1/expiryradar-linux-arm64"
      sha256 "71a2c9a78d975cd5a0d62313a713162c5c3a115aaa1bca0a66c6dee63dbfb9b2"
    end
    on_intel do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.1.1/expiryradar-linux-x64"
      sha256 "8ab16b7d82e4862e1f4360d31a8d9299da8cb8cbe1b5ecfde2eb97a3e587beda"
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
