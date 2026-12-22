cask "codex-remote" do
  version "0.6.0"
  sha256 "b0a0d312f6c7cc45b74ac8f39b99e0de84c39141f5bbe59724d3e3e94f7bb747"

  url "https://github.com/PandelisZ/codex-remote/releases/download/v#{version}/CodexRemote-#{version}.zip",
      verified: "github.com/PandelisZ/codex-remote/"
  name "Codex Remote"
  desc "Menu bar app that provisions cloud machines as remote Codex and Claude Code agents"
  homepage "https://codexremote.io/"

  depends_on macos: ">= :sequoia"

  app "CodexRemote.app"

  # The CLI ships inside the bundle; everything the menu bar does is scriptable through it.
  binary "#{appdir}/CodexRemote.app/Contents/MacOS/codex-remote"

  zap trash: [
    "~/.codex-remote",
    "~/Library/Preferences/io.codexremote.app.plist",
  ]


  caveats <<~EOS
    Codex Remote runs in the menu bar and has no Dock icon.
  EOS
end
