class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "3.66.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v3.66.0/openagentd-3.66.0-aarch64-apple-darwin.tar.gz"
    sha256 "f364f2aa6f0ca70a9055d82002fd0a931a9aa5451251aabec949dd6e0cd69795"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.66.0/openagentd-3.66.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1fe820682f1a5d695d5ef553b466f16a218b39765d20e751be56f167a6f5bbd"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v3.66.0/openagentd-3.66.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b99184ffdebdadfa33e77453a0f9ec5ca8ee2fe4584b944e1e173e463b47c28c"
    end
  end

  def install
    # Every executable at the archive root (agentd, the openagentd
    # alias, plus any future companion binary).
    Dir["*"].each { |f| bin.install f if File.file?(f) && File.executable?(f) }
  end

  def caveats
    <<~EOS
      Run `agentd --help` to get started, or see
      https://openagentd.dev for setup guides.
      Upgrade with `brew upgrade openagentd` (`agentd upgrade` does this too).
    EOS
  end

  test do
    assert_match "agentd v#{version}", shell_output("#{bin}/agentd --version")
  end
end
