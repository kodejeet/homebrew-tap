class Khat < Formula
  desc "Native Gmail inbox notifications for Linux GNOME"
  homepage "https://kodejeet.github.io/khat/"
  url "https://github.com/kodejeet/khat/archive/refs/tags/v0.1.32.tar.gz"
  sha256 "45a88228078849da68b49df2de34be9a13d3abf1f41a0522d04011f7051cb81a"
  license "GPL-3.0-or-later"
  head "https://github.com/kodejeet/khat.git", branch: "main"

  depends_on "cmake" => :build
  depends_on :linux
  depends_on "qtbase"

  def install
    system "cmake", "-S", ".", "-B", "build", "-DBUILD_TESTING=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"

    # Point desktop and systemd files at opt_prefix so upgrades keep working.
    %w[applications/khat.desktop systemd/user/khat.service].each do |rel|
      target = share/rel
      inreplace target, prefix.to_s, opt_prefix.to_s if target.exist? && target.read.include?(prefix.to_s)
    end
  end

  def caveats
    <<~EOS
      To integrate khat with GNOME and start it at login:
        mkdir -p ~/.local/share/applications ~/.local/share/systemd/user
        ln -sf #{opt_share}/applications/khat.desktop ~/.local/share/applications/khat.desktop
        ln -sf #{opt_share}/systemd/user/khat.service ~/.local/share/systemd/user/khat.service
        systemctl --user daemon-reload
        systemctl --user enable --now khat.service

      For the launcher icon, copy or symlink #{opt_share}/icons/hicolor into
      ~/.local/share/icons/ if Homebrew's share directory is not in XDG_DATA_DIRS.

      Make sure xdg-utils and a Secret Service keyring (such as GNOME Keyring)
      are installed on your system so OAuth sign-in and credential storage work.
    EOS
  end

  test do
    assert_match "khat", shell_output("#{bin}/khat --version")
  end
end
