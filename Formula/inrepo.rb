class Inrepo < Formula
  desc "Vendor upstream git repositories into inrepo_modules from declarative config"
  homepage "https://github.com/inthhq/inrepo"
  url "https://registry.npmjs.org/inrepo/-/inrepo-0.2.0.tgz"
  sha256 "d6db9fe15e8183c5cfeca1426d0fbfc8fc0812be65fe3ae1a9f77269d4516046"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/inrepo --help")
  end
end
