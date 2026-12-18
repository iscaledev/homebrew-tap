# Written by the expiryradar release workflow; edits here are overwritten.
class Expiryradar < Formula
  desc "What expires in your AWS account, and when"
  homepage "https://github.com/iscaledev/expiryradar"
  version "0.2.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.4.tgz"
      sha256 "c1295bb448ae58b20a4b94ed066ee48e66627566c3841901f8898845783c3d88"
      depends_on "node"
    end
    on_intel do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.4.tgz"
      sha256 "c1295bb448ae58b20a4b94ed066ee48e66627566c3841901f8898845783c3d88"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.4/expiryradar-linux-arm64"
      sha256 "1c302c312a9983c95994685decbaca1f23ef9ade5e6661cba55c08607c77fa1e"
    end
    on_intel do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.4/expiryradar-linux-x64"
      sha256 "7404a24987beb4acc40ca9b23bc549ee27faa9486bd27e8b651073767cd28acd"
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
