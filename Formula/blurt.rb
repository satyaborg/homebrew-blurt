class Blurt < Formula
  desc "On-device voice-to-text for macOS Apple Silicon. No cloud, no API keys"
  homepage "https://github.com/satyaborg/blurt"
  url "https://github.com/satyaborg/blurt/archive/refs/tags/v0.8.10.tar.gz"
  sha256 "c782acd5fb6007fddb3a38be07db9d597a7860347667a3eae8264e9f1fc33fd7"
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
