class Dfinstall < Formula
  desc "Dotfiles installer and manager"
  homepage "https://github.com/sresarehumantoo/dotfiles"
  version "3.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.2/dfinstall_3.0.2_darwin_arm64.tar.gz"
      sha256 "8bd6f979817de200888cf00cf750e5b26b92f206ae78162af4c0e0cd3be8f0e4"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.2/dfinstall_3.0.2_darwin_amd64.tar.gz"
      sha256 "5c9920510e70e11f4dd94f51c5075dc75f6cd0cf4179eca17e7216e9fcdeb278"
    end
  end

  on_linux do
    depends_on "git"

    on_arm do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.2/dfinstall_3.0.2_linux_arm64.tar.gz"
      sha256 "ac7dccbda14ecd6abae86813112362dcd166fc37fc5f170d5c6f5827b9ca8b3b"
    end
    on_intel do
      url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.2/dfinstall_3.0.2_linux_amd64.tar.gz"
      sha256 "8b48431965ec71dc21589fe4feecb83bb9937e018bdf2815f2b5c2a7a587cfb7"
    end
  end

  resource "content" do
    url "https://github.com/sresarehumantoo/dotfiles/releases/download/v3.0.2/dfinstall-content_3.0.2.tar.gz"
    sha256 "c3210d84515233712c0581d3f8c7050ab299f2f0e2577ee192bf48a50bad4bb9"
  end

  def install
    bin.install "dfinstall"
    resource("content").stage { pkgshare.install "config", ".dfinstall-content.json" }
  end

  test do
    assert_match "(brew)", shell_output("#{bin}/dfinstall --version")
  end
end
