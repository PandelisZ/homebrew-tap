cask "searchlight" do
  version "0.2.0"
  sha256 "b3cf0ba1ac5e7becdd4f6ef0ddfd4db6b9e488e51215b926e709ca1a5f642c4d"

  url "https://github.com/PandelisZ/searchlight/releases/download/v#{version}/Searchlight-#{version}-arm64.zip"
  name "Searchlight"
  desc "Search applications, Codex threads and Claude Code projects"
  homepage "https://github.com/PandelisZ/searchlight"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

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
