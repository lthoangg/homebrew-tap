class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.4.0/openagentd-4.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "7e892926e8307d4e7ef8f5f3f91400274a60144f77d616ab51af5984e502248d"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.4.0/openagentd-4.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d9af573b62df82444abe066f0f9b87062d12b238e0190d3ae9d5a2ec83da03c"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.4.0/openagentd-4.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c02875c8ef067a57d5aa4bd7ab763a544f7839823dcd3d02b2287acb65d7be0d"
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
