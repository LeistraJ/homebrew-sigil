require "language/node"

class SigilCli < Formula
  desc "Local-first project memory and governance engine for AI-assisted development"
  homepage "https://github.com/LeistraJ/sigil"
  url "https://registry.npmjs.org/@leistraj/sigil/-/sigil-0.1.1.tgz"
  sha256 "1bf4ea14967e6970548244d6155f2a3e8a6eab15f06d98b939395291ca902292"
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
