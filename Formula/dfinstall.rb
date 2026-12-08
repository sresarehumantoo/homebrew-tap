class Dfinstall < Formula
  desc "Dotfiles installer and manager"
  homepage "https://github.com/sresarehumantoo/dotfiles"
  version "3.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.2.0/dfinstall_3.2.0_darwin_arm64.tar.gz"
      sha256 "5b6dbcc9611e42e4c813662252ef1ffed397db3fd645beb3fa1b7e432702b03e"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.2.0/dfinstall_3.2.0_darwin_amd64.tar.gz"
      sha256 "6bcab58c9e738aaa8feff947c319e03972602f0b2231613e6dca6d1a8b0ba364"
    end
  end

  on_linux do
    depends_on "git"

    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.2.0/dfinstall_3.2.0_linux_arm64.tar.gz"
      sha256 "448b858793d6c9a89cc69831e032405d0ee4f71c8b67802a0c83b4acd4cf4c73"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.2.0/dfinstall_3.2.0_linux_amd64.tar.gz"
      sha256 "753f3c7c0f659bc48d0d035af1fd4e8c1c176fb7df7ffee60a718299e872ae5f"
    end
  end

  resource "content" do
    url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.2.0/dfinstall-content_3.2.0.tar.gz"
    sha256 "1267d4e3b90b305c62919406043aa5b0795862f8ce37d015f2799aab06ad259e"
  end

  def install
    bin.install "dfinstall"
    resource("content").stage { pkgshare.install "config", ".dfinstall-content.json" }
  end

  test do
    assert_match "(brew)", shell_output("#{bin}/dfinstall --version")
  end
end
