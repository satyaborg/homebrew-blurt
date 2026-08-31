class Blurt < Formula
  desc "On-device voice-to-text for macOS Apple Silicon. No cloud, no API keys"
  homepage "https://github.com/satyaborg/blurt"
  url "https://github.com/satyaborg/blurt/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "4631f93e075051ce23b693126775c82ef52383539cf5c1ed7220a38faa894057"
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

      First run will download the default Qwen3-ASR model (~1 GB).

      Usage: press the ` / ~ key, speak, then press it again to paste.
      Run `blurt shortcut right-cmd` to restore the previous shortcut.
    EOS
  end

  test do
    assert_match "usage:", shell_output("#{bin}/blurt --help", 2)
  end
end
