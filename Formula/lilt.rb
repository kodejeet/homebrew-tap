class Lilt < Formula
  desc "Keyboard-driven application launcher for Wayland and X11"
  homepage "https://github.com/kodejeet/lilt"
  url "https://github.com/kodejeet/lilt/archive/711b4cec47daa9b9b2ed098845d4124c32b2a2ac.tar.gz"
  version "0.1.0-dev.20261228"
  sha256 "fffcb7a9de00a397815c0f0c432f894b83980035371231942a96db3b1bed72fe"
  license "MIT"
  head "https://github.com/kodejeet/lilt.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on :linux
  depends_on "libxkbcommon"

  def install
    system "cargo", "install", *std_cargo_args

    desktop = "packaging/local.lilt.Launcher.desktop"
    inreplace desktop, "Exec=lilt", "Exec=\"#{opt_bin}/lilt\""
    (share/"applications").install desktop
    (share/"icons").install "packaging/icons/hicolor"

    inreplace "packaging/lilt.service", "%h/.local/bin/lilt-ui", "\"#{opt_bin}/lilt-ui\""
    (share/"systemd/user").install "packaging/lilt.service"
    doc.install "packaging/config" => "config.example"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Bind Alt+Space in your desktop settings to:
        #{opt_bin}/lilt

      If Lilt is missing from your desktop menu, include
      #{opt_share} in your session's XDG_DATA_DIRS for app and icon discovery.

      Lilt runs on demand. The optional resident unit is at:
        #{opt_share}/systemd/user/lilt.service
    EOS
  end

  test do
    %w[lilt lilt-ui].each do |executable|
      assert_match "Usage: lilt", shell_output("#{bin}/#{executable} --help")
    end
    desktop = (share/"applications/local.lilt.Launcher.desktop").read
    assert_match opt_bin.to_s, desktop
    assert_match "Icon=local.lilt.Launcher", desktop
    %w[16 22 24 32 36 48 64 72 96 128 192 256 512].each do |size|
      assert_path_exists share/"icons/hicolor/#{size}x#{size}/apps/local.lilt.Launcher.png"
    end
    assert_match opt_bin.to_s, (share/"systemd/user/lilt.service").read
  end
end
