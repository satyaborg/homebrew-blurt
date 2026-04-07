class Blurt < Formula
  desc "On-device voice-to-text for macOS Apple Silicon. No cloud, no API keys"
  homepage "https://github.com/satyaborg/blurt"
  url "https://github.com/satyaborg/blurt/archive/refs/tags/v0.8.3.tar.gz"
  sha256 "34ff5c7b58432ec48494cfc12c32a0f5a55769d28419d199e6c0dcf9cf041d35"
  license "MIT"

  depends_on "portaudio"
  depends_on "python@3.12"
  depends_on :macos
  depends_on arch: :arm64

  def install
    python3 = Formula["python@3.12"].opt_bin/"python3.12"
    system python3, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "blurt==#{version}"
    bin.install_symlink Dir[libexec/"bin/blurt"]
  end

  def caveats
    <<~EOS
      Blurt requires macOS accessibility permissions for keyboard listening
      and paste simulation. Grant access in:
        System Settings → Privacy & Security → Accessibility

      First run will download the Whisper model (~3 GB).

      Usage: hold right ⌘, speak, release — text pastes at cursor.
    EOS
  end

  test do
    assert_match "usage:", shell_output("#{bin}/blurt --help", 2)
  end
end
