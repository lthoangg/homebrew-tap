class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.4.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.4.1/openagentd-4.4.1-aarch64-apple-darwin.tar.gz"
    sha256 "fc063058a9f5535d7fa6faf9f5ea57406f783c47e77b2931903b570b2f598996"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.4.1/openagentd-4.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f9c0f4f576f3f9929669dcfc1b2855a4aa655b01827b856c67c53eaa5941ed4"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.4.1/openagentd-4.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4210f67804c148baf0a65d12edb528b8f000affc82bdeed8cc20d7fecd94c73e"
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
