class Blurt < Formula
  desc "On-device voice-to-text for macOS Apple Silicon. No cloud, no API keys"
  homepage "https://github.com/satyaborg/blurt"
  url "https://github.com/satyaborg/blurt/archive/refs/tags/v0.8.11.tar.gz"
  sha256 "75b0c28b71ba6706a678de1f049cd489618cc5e782b5b2cfa660731c273543a1"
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
