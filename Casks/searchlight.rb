cask "searchlight" do
  version "0.2.1"
  sha256 "660243a3f8d2be378e99664c6716ccfe0e50b530269380897987849b9a758392"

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
