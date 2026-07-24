# Formula template for the samdotson61/homebrew-tap tap.
# scripts/release.sh substitutes the version and checksums from the published
# release and pushes the result, so the tap can never drift from the binaries.
# Do not edit the generated Formula/gpty.rb by hand — edit this template.
class Gpty < Formula
  desc "Shared terminal for LLM agents and humans, over real tmux (gpty + gmux)"
  homepage "https://github.com/samdotson61/gpty"
  version "0.7.1"
  license "MIT"

  # tmux is the one runtime dependency gpty does not ship: it orchestrates the
  # real thing rather than reimplementing it.
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.1/gpty_0.7.1_darwin_arm64.tar.gz"
      sha256 "8d0be23e4573d05a921a6ac8d371139c46c1322227073d8c566474b1305132e2"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.1/gpty_0.7.1_darwin_amd64.tar.gz"
      sha256 "be84542217234ac75ca4357a49eeba96c77a63a72277e9a1fd2c9af402ad3eb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.1/gpty_0.7.1_linux_arm64.tar.gz"
      sha256 "882bba42ba3400e6f4341fe4d9b141dbd8af35cfd73648907df4a265a1e74073"
    end
    on_intel do
      url "https://github.com/samdotson61/gpty/releases/download/v0.7.1/gpty_0.7.1_linux_amd64.tar.gz"
      sha256 "e1c33c1b5b43b06486aa625a2c172cb14a3e115e571757ddc2e9b1b06797ea05"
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
