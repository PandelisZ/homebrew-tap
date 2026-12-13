cask "searchlight" do
  version "0.4.0"
  sha256 "357d03c8e6235ad4e997fd0e0c5020d4622b57148d24e213e9fad5d9c410f1b8"

  url "https://github.com/PandelisZ/searchlight/releases/download/v#{version}/Searchlight-#{version}-arm64.zip"
  name "Searchlight"
  desc "Search Mac apps, Codex and Claude threads, files and artifacts"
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
