cask "macsnip" do
  version "1.9.0"
  sha256 "1919f34f6c11ace612afd903ec893f7b52b1c42f67ae31c92057ac4afe6fdee0"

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
