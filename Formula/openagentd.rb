class Openagentd < Formula
  desc "Local coding agent server and CLI"
  homepage "https://openagentd.dev"
  version "4.2.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lthoangg/openagentd/releases/download/v4.2.0/openagentd-4.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "7ea5b73c31c45ce46b6968a286499f9adbc9143829395bf0ca3bac212fa43c56"
  end

  on_linux do
    on_arm do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.2.0/openagentd-4.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51311823d41e19ca20a4f06fddefdf68785813536dd958afb6a4294c42d59b20"
    end
    on_intel do
      url "https://github.com/lthoangg/openagentd/releases/download/v4.2.0/openagentd-4.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a8a45c1152754ef85a3f77eb1bf1c92beca8809c7f0763d739abc850f62ce02"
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
