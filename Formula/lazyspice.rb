class Lazyspice < Formula
  desc "Terminal UI for git-spice"
  homepage "https://github.com/brecke/lazyspice"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.3.0/lazyspice_v0.3.0_darwin_arm64.tar.gz"
      sha256 "ac51ca5981d3d879aa49b73fd6e2acddbab8aa2e80d66c65013cdc68bd0b964c"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.3.0/lazyspice_v0.3.0_darwin_amd64.tar.gz"
      sha256 "9d1923d1ba2ea0eef3096eab6e89bc447736bbf5626aa2f5977a3c9f19c4b2d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.3.0/lazyspice_v0.3.0_linux_arm64.tar.gz"
      sha256 "9238a3cb901a12462c99052e6909f4d131c2611f4a15a0039b7e06d196403b0a"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.3.0/lazyspice_v0.3.0_linux_amd64.tar.gz"
      sha256 "f096fc8d29d9e1144a3a41855e9d0f2c719f822d3b23b6397d63667601cf94d5"
    end
  end

  def install
    bin.install "lazyspice"
  end

  # Not a depends_on: that would install a second git-spice over one from its cask, mise or go install.
  def caveats
    "lazyspice needs git-spice on your PATH: brew install git-spice"
  end

  test do
    assert_equal "lazyspice v#{version}", shell_output("#{bin}/lazyspice --version").strip
  end
end
