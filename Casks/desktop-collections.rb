cask "desktop-collections" do
  version "0.3.0"
  sha256 "f01debe2fe0dc103d6886452112390fea1ef0b52ad53bb9b5c27f7ce8c594cf0"

  url "https://github.com/Konermann/desktop_collections/releases/download/macos-v#{version}/Desktop-Collections-macos-#{version}-arm64.zip"
  name "Desktop Collections"
  desc "App switcher that groups windows across desktops and displays"
  homepage "https://github.com/Konermann/desktop_collections"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Desktop Collections.app"

  uninstall quit: "io.github.konermann.desktopcollections"

  zap trash: [
    "~/Library/Application Support/Desktop Collections",
    "~/Library/Logs/Desktop Collections",
    "~/Library/Preferences/io.github.konermann.desktopcollections.plist",
  ]

  caveats <<~EOS
    Apple has not notarized this app, so macOS blocks its first start.
    Open it once, then choose "Open Anyway" in System Settings > Privacy & Security.
  EOS
end
