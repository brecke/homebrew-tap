class Lazyspice < Formula
  desc "Terminal UI for git-spice"
  homepage "https://github.com/brecke/lazyspice"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.2.0/lazyspice_v0.2.0_darwin_arm64.tar.gz"
      sha256 "1cb1a2a7cd11f63350d0dc7f377d0bc0b9d8caa3aad17945737c4eb6a082fa45"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.2.0/lazyspice_v0.2.0_darwin_amd64.tar.gz"
      sha256 "bdba288a9b01f4a5892d85c9a298057104cb4c8b8e661880b77d1e537cad0ddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brecke/lazyspice/releases/download/v0.2.0/lazyspice_v0.2.0_linux_arm64.tar.gz"
      sha256 "38f4e17ceaed436ccc8f1b1b1775c20d02556f21262f9fe293ce94ce4a6979c3"
    end
    on_intel do
      url "https://github.com/brecke/lazyspice/releases/download/v0.2.0/lazyspice_v0.2.0_linux_amd64.tar.gz"
      sha256 "371a47b01a848620f1546d6b855b452c46992629d4b58e3c1e49b10e81c43bd9"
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
