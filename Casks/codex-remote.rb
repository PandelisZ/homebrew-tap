cask "codex-remote" do
  version "0.6.1"
  sha256 "88eaad0d157c3b19189d58ab103bd08c437494b4560878f652a2cfc70ac092f7"

  url "https://github.com/PandelisZ/codex-remote/releases/download/v#{version}/CodexRemote-#{version}.zip",
      verified: "github.com/PandelisZ/codex-remote/"
  name "Codex Remote"
  desc "Menu bar app that provisions cloud machines as remote Codex and Claude Code agents"
  homepage "https://codexremote.io/"

  auto_updates true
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
