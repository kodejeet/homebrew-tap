class Lilt < Formula
  desc "Keyboard-driven application launcher for Wayland and X11"
  homepage "https://github.com/kodejeet/lilt"
  url "https://github.com/kodejeet/lilt/archive/096fb4bfd1acc68b79d6f8a3df7699e0512944e6.tar.gz"
  version "0.1.0-dev.20261227"
  sha256 "676b575f42c226dd81a6355c74e6a31b58802881746f6a1eab4047f7a1fc001f"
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

    inreplace "packaging/lilt.service", "%h/.local/bin/lilt-ui", "\"#{opt_bin}/lilt-ui\""
    (share/"systemd/user").install "packaging/lilt.service"
    doc.install "packaging/config" => "config.example"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Bind Alt+Space in your desktop settings to:
        #{opt_bin}/lilt

      Lilt runs on demand. The optional resident unit is at:
        #{opt_share}/systemd/user/lilt.service
    EOS
  end

  test do
    %w[lilt lilt-ui].each do |executable|
      assert_match "Usage: lilt", shell_output("#{bin}/#{executable} --help")
    end
    assert_match opt_bin.to_s, (share/"applications/local.lilt.Launcher.desktop").read
    assert_match opt_bin.to_s, (share/"systemd/user/lilt.service").read
  end
end
