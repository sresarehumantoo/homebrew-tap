class Dfinstall < Formula
  desc "Dotfiles installer and manager"
  homepage "https://github.com/sresarehumantoo/dotfiles"
  version "3.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.1.0/dfinstall_3.1.0_darwin_arm64.tar.gz"
      sha256 "e2b0d6d4badabc249a2d9853031f668c4e4bdf21ca704bb85ac3789bdb0a33bd"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.1.0/dfinstall_3.1.0_darwin_amd64.tar.gz"
      sha256 "6ecb100dd9224b809da078fd77b478877a46c08e1843a66824bb4a2d93d6fba7"
    end
  end

  on_linux do
    depends_on "git"

    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.1.0/dfinstall_3.1.0_linux_arm64.tar.gz"
      sha256 "5c6519ed9b5e155e46be18fcdeae8a6ae855d79c21721a103b820e7be8c82a73"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.1.0/dfinstall_3.1.0_linux_amd64.tar.gz"
      sha256 "e594ed216830e1471a6ff37e7b3abdb4ed1c3e72258d7b957867d6b0694ff000"
    end
  end

  resource "content" do
    url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.1.0/dfinstall-content_3.1.0.tar.gz"
    sha256 "17613e8cb6f4cfd9557b56eff44bbf1c745aa09cda8a49c8add5d9326671bc49"
  end

  def install
    bin.install "dfinstall"
    resource("content").stage { pkgshare.install "config", ".dfinstall-content.json" }
  end

  test do
    assert_match "(brew)", shell_output("#{bin}/dfinstall --version")
  end
end
