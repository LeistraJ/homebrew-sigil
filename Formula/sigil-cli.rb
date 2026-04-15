require "language/node"

class SigilCli < Formula
  desc "Local-first project memory and governance engine for AI-assisted development"
  homepage "https://github.com/LeistraJ/sigil"
  url "https://registry.npmjs.org/@leistraj/sigil/-/sigil-0.1.3.tgz"
  sha256 "85e13ca2945f08b0ca9471c1becd607dc847bcf006d015e57c88373e3ab19d83"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.", shell_output("#{bin}/sigil --version")
    assert_match "Sigil not initialized", shell_output("#{bin}/sigil status 2>&1", 1)
  end
end
