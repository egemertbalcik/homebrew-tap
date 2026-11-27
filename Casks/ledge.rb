cask "ledge" do
  version "1.4.0"
  sha256 "efa49dcb32a533aca5adbbe369c071ac97f5662474798d6ca074a22c1901397e"

  url "https://github.com/egemertbalcik/Ledge/releases/download/v#{version}/Ledge-#{version}.dmg"
  name "Ledge"
  desc "Notch app that shows music, timers, calendar and weather on the MacBook notch"
  homepage "https://ledgeapp.dev/"

  livecheck do
    url "https://github.com/egemertbalcik/Ledge/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ledge.app"

  uninstall quit: "com.egemert.ledge"

  # Notes (~/Library/Application Support/Ledge/Notes) is the user's own writing,
  # so zap leaves it alone and removes only the app's state, caches and settings.
  zap trash: [
    "~/Library/Application Support/Ledge/*.json*",
    "~/Library/Caches/com.egemert.ledge",
    "~/Library/HTTPStorages/com.egemert.ledge",
    "~/Library/HTTPStorages/com.egemert.ledge.binarycookies",
    "~/Library/Preferences/com.egemert.ledge.plist",
  ]
end
