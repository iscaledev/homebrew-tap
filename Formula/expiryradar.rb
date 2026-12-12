# Written by the expiryradar release workflow; edits here are overwritten.
class Expiryradar < Formula
  desc "What expires in your AWS account, and when"
  homepage "https://github.com/iscaledev/expiryradar"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.1.tgz"
      sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
      depends_on "node"
    end
    # No Intel Mac binary.
    on_intel do
      url "https://registry.npmjs.org/expiryradar/-/expiryradar-0.2.1.tgz"
      sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
      depends_on "node"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.1/expiryradar-linux-arm64"
      sha256 "d0beb87c76ea622f24a0ec5fdf2c26d2ec803b91e74bd45f321d7f9641657017"
    end
    on_intel do
      url "https://github.com/iscaledev/expiryradar/releases/download/v0.2.1/expiryradar-linux-x64"
      sha256 "07f670119221932fbad588d49dc39c7491f8c169a1519506f0edce6ae42edd9c"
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
