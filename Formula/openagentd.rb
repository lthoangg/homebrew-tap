class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.11.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.11.0/openagentd-4.11.0-aarch64-apple-darwin.tar.gz"
    sha256 "ffaac69e70cbe9d549cf349d5cdadb504dea724e19585f350ab0abf0c8ddd42c"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.11.0/openagentd-4.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12cf2a052f32b7dafa58adc02e2a664c2a70c0da6ff16b8a10b2c6a123fdf822"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.11.0/openagentd-4.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f29346f9acb1bb44a32065e32f08265cb56f609a80aaa7712dab8a64de989c5f"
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
