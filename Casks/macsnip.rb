cask "macsnip" do
  version "1.3.0"
  sha256 "3dc2b2e6213862680c810b68c9c8a7077f655e510e03e98eb5dbbf34ce100415"

  url "https://github.com/JoergBrors/mac-snip/releases/download/v#{version}/MacSnip-#{version}-arm64.dmg"
  name "MacSnip"
  desc "Screenshot and snipping tool with on-device image descriptions"
  homepage "https://github.com/JoergBrors/mac-snip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacSnip.app"

  uninstall quit: "app.macsnip.MacSnip"
end
