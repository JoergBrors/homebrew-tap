cask "macsnip" do
  version "1.2.0"
  sha256 "7ea26b220f7cc20722df5be2808f6a841b20a34dd50dc3e5b3e3b8e6e9b45ea2"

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
