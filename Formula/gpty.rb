# Formula template for the samdotson61/homebrew-tap tap.
# scripts/release.sh substitutes the version and checksums from the published
# release and pushes the result, so the tap can never drift from the binaries.
# Do not edit the generated Formula/gpty.rb by hand — edit this template.
class Gpty < Formula
  desc "Shared terminal for LLM agents and humans, over real tmux (gpty + gmux)"
  homepage "https://github.com/samdotson61/gpty"
  version "0.7.0"
  license "MIT"

  # tmux is the one runtime dependency gpty does not ship: it orchestrates the
  # real thing rather than reimplementing it.
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.0/gpty_0.7.0_darwin_arm64.tar.gz"
      sha256 "d4c3d42a381f69e69b3de867d9d6a898002d167e77e5bf1afa47ebe4345511ce"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.0/gpty_0.7.0_darwin_amd64.tar.gz"
      sha256 "1b8fb141229b87518e06e73c4b47226b5ac4f092d5e78b677d550ce0995e2642"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.0/gpty_0.7.0_linux_arm64.tar.gz"
      sha256 "e28a55a7eea239b2a39c52eb5cc55ca51cab7a4dd385bc8ede2042b17af2eeb6"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.0/gpty_0.7.0_linux_amd64.tar.gz"
      sha256 "11834179978ca0ec99c08e42ff9d82dd131572de3d1ad012a4ccbdad5b960562"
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
