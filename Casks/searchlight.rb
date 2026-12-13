cask "searchlight" do
  version "0.3.0"
  sha256 "c048c96f3dfeb903b5cf95776ab1a34e2d12733e8b864ef57e6f450cf5921f4f"

  url "https://github.com/PandelisZ/searchlight/releases/download/v#{version}/Searchlight-#{version}-arm64.zip"
  name "Searchlight"
  desc "Search applications, Codex threads and Claude Code projects"
  homepage "https://github.com/PandelisZ/searchlight"

  depends_on arch: :arm64
  depends_on macos: :tahoe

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
