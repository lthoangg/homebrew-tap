class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.0.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.0.0/openagentd-4.0.0-aarch64-apple-darwin.tar.gz"
    sha256 "1cb915841e27d8a6107216770e7161e186624b82d510b2dd594c1eb85ba133c8"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.0.0/openagentd-4.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1207750d914fa674e0879eff0ef29b9b58617195d9ac06f0a2a8f28ed5f9c0f"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.0.0/openagentd-4.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c171f1383129c7086489dc9b82b8f5bb76f2e522c448a73aa146f4e400115fe0"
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
