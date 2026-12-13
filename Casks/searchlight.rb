cask "searchlight" do
  version "0.1.1"
  sha256 "3fb37582875e1941b41c9941b7280a54bb2c29073b0fc3f82039d840d41ba0ee"

  url "https://github.com/PandelisZ/searchlight/releases/download/v#{version}/Searchlight-#{version}-arm64.zip"
  name "Searchlight"
  desc "Search applications, Codex threads and Claude Code projects"
  homepage "https://github.com/PandelisZ/searchlight"

  depends_on arch: :arm64

  app "Searchlight.app"

  zap trash: [
    "~/Library/Application Support/Searchlight",
    "~/Library/Caches/dev.searchlight.launcher",
  ]

  caveats <<~EOS
    Searchlight is ad-hoc signed and not notarized by Apple.
    Press Option-Space to open it and Command-J to toggle agent search.
  EOS
end
