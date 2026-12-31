class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.9.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.9.0/openagentd-4.9.0-aarch64-apple-darwin.tar.gz"
    sha256 "4eec8124978f2c06064181f51e5a673874d9850358ebb83cdceb8bde7bef7df3"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.9.0/openagentd-4.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c84260a88f437e41dccd2de6fd6e0cb76834c1b07a405312bcfbc0efbdbe1e3"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.9.0/openagentd-4.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88f69cbd8ae440b7ab195c30b8ecbe80e3c929b116e90d4eaa8c7233bbae7fca"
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
