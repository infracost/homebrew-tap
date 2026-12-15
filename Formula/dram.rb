class Dram < Formula
  desc "Review your local AI coding agent history"
  homepage "https://github.com/infracost/dram"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.infracost.io/dram/darwin/arm64/v0.1.1/dram-darwin-arm64.tar.gz"
      sha256 "2c9fa2f77566233620ce76fc006871d4067ece404e84700dfdcd6e4c65abc178"
    end
    on_intel do
      url "https://releases.infracost.io/dram/darwin/amd64/v0.1.1/dram-darwin-amd64.tar.gz"
      sha256 "9ddf9e5d53489fafc1b0007dea77943c1b6b67c70fc1341eaef8e21718eb5391"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.infracost.io/dram/linux/arm64/v0.1.1/dram-linux-arm64.tar.gz"
      sha256 "8dd2c82e8a1391f294c85d3dc0a6839c97a26a20ed55922c46b4cc1e698c7687"
    end
    on_intel do
      url "https://releases.infracost.io/dram/linux/amd64/v0.1.1/dram-linux-amd64.tar.gz"
      sha256 "ef5679c24081f8d4ec371bd04a2e440596ba47cd02a23c112b57d393787fb388"
    end
  end

  def install
    # The Claude Code plugin runs the dram in its own bin folder, so keep the bundle together.
    libexec.install Dir["*"], ".claude-plugin"
    bin.install_symlink libexec/"plugin/bin/dram"
  end

  def caveats
    <<~EOS
      Run setup to find your agents and choose what to review:
        dram setup

      To add the Claude Code plugin, or update it after an upgrade:
        dram plugin install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dram --version")
  end
end
