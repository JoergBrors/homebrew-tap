cask "macsnip" do
  version "1.8.0"
  sha256 "2a6e2a9f9f5b13ef8576c028d68e6b163188f9ed86765b762cad18aabb13d35a"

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
