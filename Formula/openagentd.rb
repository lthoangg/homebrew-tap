class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.3.0/openagentd-4.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "f4b34c9ce34c5d60b840de516e9f6a9d49046808a892f5f01f6542aa9ba11127"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.3.0/openagentd-4.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7991346d9fe4e23c3337755f142e1295d0d94baad9d1a010f58c8e8d3903fb0f"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.3.0/openagentd-4.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7c9cc81c8f3f774df3ca821d80bed65ca1ab8c0c95d272db3aec244d1962960"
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
