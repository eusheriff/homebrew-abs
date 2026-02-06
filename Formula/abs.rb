require "language/node"

class Abs < Formula
  desc "The sovereign firewall for AI agents"
  homepage "https://abscore.app"
  url "https://registry.npmjs.org/@oconnectortechnology/abs-cli/-/abs-cli-1.0.0-beta.1.tgz"
  sha256 "93eca69ac798e80e31fec1f89d244b65a3650d30b634d8e3a10bedb3eda6adcb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Manú", shell_output("#{bin}/abs --help")
  end
end
