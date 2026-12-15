class Dram < Formula
  desc "Review your local AI coding agent history"
  homepage "https://github.com/infracost/dram"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://releases.infracost.io/dram/darwin/arm64/v0.1.0/dram-darwin-arm64.tar.gz"
      sha256 "d561532078221c55a49d2be63d9585c64c5cba0438e81720e53ee8b3770e2a44"
    end
    on_intel do
      url "https://releases.infracost.io/dram/darwin/amd64/v0.1.0/dram-darwin-amd64.tar.gz"
      sha256 "d8b8ff508fda96b4dbf64e33cf94434bdcffa342a4728e3d794acbc3111858a8"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.infracost.io/dram/linux/arm64/v0.1.0/dram-linux-arm64.tar.gz"
      sha256 "1f40fb565a60b794cce2f5bd3de60a90037757d2e7f26b7937645edf9de6e067"
    end
    on_intel do
      url "https://releases.infracost.io/dram/linux/amd64/v0.1.0/dram-linux-amd64.tar.gz"
      sha256 "12549c0301098a9e822131ffb580a7056971221f438500d4d454292768b81e22"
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

      To add the Claude Code plugin:
        claude plugin marketplace add #{opt_libexec}
        claude plugin install dram@dram
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dram --version")
  end
end
