# Formula template for the samdotson61/homebrew-tap tap.
# scripts/release.sh substitutes the version and checksums from the published
# release and pushes the result, so the tap can never drift from the binaries.
# Do not edit the generated Formula/gpty.rb by hand — edit this template.
class Gpty < Formula
  desc "Shared terminal for LLM agents and humans, over real tmux (gpty + gmux)"
  homepage "https://github.com/samdotson61/gpty"
  version "0.9.2"
  license "MIT"

  # tmux is the one runtime dependency gpty does not ship: it orchestrates the
  # real thing rather than reimplementing it.
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.9.2/gpty_0.9.2_darwin_arm64.tar.gz"
      sha256 "5278b018a6946b78ef0dc120449cbd4756f671b043cc4f435b8ee7855a93d3c7"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.9.2/gpty_0.9.2_darwin_amd64.tar.gz"
      sha256 "4026d4c87b541b19b1227713957fd1673e24e426bee02be1e5658ce407a8db33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.9.2/gpty_0.9.2_linux_arm64.tar.gz"
      sha256 "b7dd3e925ee44ea4abd44e6dbd38e8ca4fc6d7019d5695b97f5f58f09d414f8e"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.9.2/gpty_0.9.2_linux_amd64.tar.gz"
      sha256 "1bfc1f0ceb3c1e7cf95978fd7bef1dc05c8402c5d220de09f122020cbbe0801b"
    end
  end

  def install
    bin.install "gpty", "gmux"
  end

  def caveats
    <<~EOS
      Install the tmux config (PowerShell-7 panes on Windows, truecolor everywhere):
        gpty setup

      Register with Claude Code so local agents can drive terminals:
        claude mcp add gpty -- gpty mcp

      Check the install (tmux >= 3.2 + control-mode probe):
        gpty doctor
    EOS
  end

  test do
    assert_match "gpty #{version}", shell_output("#{bin}/gpty version")
    assert_match "gmux #{version}", shell_output("#{bin}/gmux version")
  end
end
