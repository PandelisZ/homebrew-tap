cask "searchlight" do
  version "0.7.1"
  sha256 "770db93052ba14e67795a345ed1ca61f120c688ffa03c2a026a486236225934c"

  url "https://github.com/PandelisZ/searchlight/releases/download/v#{version}/Searchlight-#{version}-arm64.zip"
  name "Searchlight"
  desc "Search Mac apps, Codex and Claude threads, files and artifacts"
  homepage "https://github.com/PandelisZ/searchlight"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Searchlight.app"

  zap trash: [
    "~/Library/Application Support/Searchlight",
    "~/Library/Caches/dev.searchlight.launcher",
  ]

  caveats <<~EOS
    Press Option-Space to open it and Command-J to toggle agent search.
  EOS
end
