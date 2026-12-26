class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.8.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.8.0/openagentd-4.8.0-aarch64-apple-darwin.tar.gz"
    sha256 "8645a81b58599a675d968c2c5875d797ea0d33e3e8fba5b7fd2acb1aba452bf4"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.8.0/openagentd-4.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "657bd177dd4b54eb03485ddd0829092fe68a0eac288aa6510db0fa669a602ec5"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.8.0/openagentd-4.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "432eaf00fe5d0975dd7bc3091acd823e0b8bef157d9e888c3c120ba7e4956c93"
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
