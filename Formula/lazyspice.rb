class Lazyspice < Formula
  desc "Terminal UI for git-spice"
  homepage "https://github.com/brecke/lazyspice"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.4.0/lazyspice_v0.4.0_darwin_arm64.tar.gz"
      sha256 "564eafecd9b8b6cc761b919a7a7d32ac0fd9f37a016a1c48df1542240ddcc8bc"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.4.0/lazyspice_v0.4.0_darwin_amd64.tar.gz"
      sha256 "6bf24422810ec0544245b2bac6f86529d3e89a494eaaf34dcc118d9fcd6359bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.4.0/lazyspice_v0.4.0_linux_arm64.tar.gz"
      sha256 "9bf16c091ad9f673dae04ab26e6755d57c0e3b2b4a306f100bfb0f9b15bc830c"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.4.0/lazyspice_v0.4.0_linux_amd64.tar.gz"
      sha256 "b4f6e51aa1b17156e81e7cbb857af08482d90df2a8e016046d716b07510f158a"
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
