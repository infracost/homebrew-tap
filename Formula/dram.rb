class Dram < Formula
  desc "Review your local AI coding agent history"
  homepage "https://github.com/infracost/dram"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.infracost.io/dram/darwin/arm64/v0.1.3/dram-darwin-arm64.tar.gz"
      sha256 "39e544cd82da732644ab52c384c253ef1272ba8bbdfeb8fbb9f5f322243d7cb8"
    end
    on_intel do
      url "https://releases.infracost.io/dram/darwin/amd64/v0.1.3/dram-darwin-amd64.tar.gz"
      sha256 "c32b40ccf346fc6119e803d92a0acb82673b8a4c17bd716245a12f47f095e393"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.infracost.io/dram/linux/arm64/v0.1.3/dram-linux-arm64.tar.gz"
      sha256 "70144b8b16118d54d42b6ee692e5dae9e8d49ae369fd26f4e46dc01140003d6f"
    end
    on_intel do
      url "https://releases.infracost.io/dram/linux/amd64/v0.1.3/dram-linux-amd64.tar.gz"
      sha256 "bb29c056e7209f80742c340ca111d6b65a7274f6fc5268a3442d6b828ebf57cc"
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
