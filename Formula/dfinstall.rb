class Dfinstall < Formula
  desc "Dotfiles installer and manager"
  homepage "https://github.com/sresarehumantoo/dotfiles"
  version "3.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.3/dfinstall_3.0.3_darwin_arm64.tar.gz"
      sha256 "da20c2e95e4c535f192e6dee821decb0be7ff0c4740f1f60a122923e865cbd80"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.3/dfinstall_3.0.3_darwin_amd64.tar.gz"
      sha256 "ccf90df851869525e711dee4bbb88ea406c861bf11a318be0228bb7d08391a7c"
    end
  end

  on_linux do
    depends_on "git"

    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.3/dfinstall_3.0.3_linux_arm64.tar.gz"
      sha256 "f9f42e5e75c73def6f3c30926758ddfd4b8381548f218a521ecba9f5093d3a79"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.3/dfinstall_3.0.3_linux_amd64.tar.gz"
      sha256 "c4f1ffe5130e5755633d6af515c29c2ddf5278937f6e0f2a08cbb4e905b71878"
    end
  end

  resource "content" do
    url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.3/dfinstall-content_3.0.3.tar.gz"
    sha256 "ff6eb11a03f2f50d968a80024f2d0cc299a18f116e4d76bb996fbda9cfe20879"
  end

  def install
    bin.install "dfinstall"
    resource("content").stage { pkgshare.install "config", ".dfinstall-content.json" }
  end

  test do
    assert_match "(brew)", shell_output("#{bin}/dfinstall --version")
  end
end
