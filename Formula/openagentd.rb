class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.7.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.7.0/openagentd-4.7.0-aarch64-apple-darwin.tar.gz"
    sha256 "70878296f63473d2c3625dfa45b309c952ca45b2afc33b15cb7d61e0d6efab23"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.7.0/openagentd-4.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f9cf167a3946b5bda556bfce891301f42e8879e87eb93a2e696648c8e8209d0"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.7.0/openagentd-4.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e657d690b4c0004ad95ccaaf3401399099c7485fd43d3f97ab306dedce046693"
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
