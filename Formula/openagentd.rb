class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.10.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.10.0/openagentd-4.10.0-aarch64-apple-darwin.tar.gz"
    sha256 "f8990a7e7447975b722c32dbbbee38edf3c37bf663a0e7dcb1f528226ee384c6"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.10.0/openagentd-4.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f22336ac547572a0a47f7848f1f83ffd87cb855684a3537ea27cbdf2713daf6"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.10.0/openagentd-4.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f130e22494235fce97284ce60bd79ee219b7bbf97c40964a63a488ff433c10b"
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
