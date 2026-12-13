cask "searchlight" do
  version "0.7.0"
  sha256 "8f6c67e794461f5f1f2bd3069862aadce04934af62754d9cca6d86411e8297ea"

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
