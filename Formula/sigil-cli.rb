require "language/node"

class SigilCli < Formula
  desc "Local-first project memory and governance engine for AI-assisted development"
  homepage "https://github.com/LeistraJ/sigil"
  url "https://registry.npmjs.org/@leistraj/sigil/-/sigil-0.1.6.tgz"
  sha256 "1a3f79ea2143f43a8d90a628b2237e45c680d6f652fb36e49e89f42cc8a92289"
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
