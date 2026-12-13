cask "searchlight" do
  version "0.6.1"
  sha256 "62d37283951e69a5a39bc49ef565b488ad6cfe1c7971716ea1a5b0c7483c0239"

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
    Press Option-Space to open it and Command-J to toggle agent search.
  EOS
end
