require "language/node"

class SigilCli < Formula
  desc "Local-first project memory and governance engine for AI-assisted development"
  homepage "https://github.com/LeistraJ/sigil"
  url "https://registry.npmjs.org/@leistraj/sigil/-/sigil-0.1.0.tgz"
  sha256 "09c845a5ed34900e8274408e8b3d483da4885659949b5e17b2c3b25495de09b3"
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
