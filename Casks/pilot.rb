cask "pilot" do
  version "1.9.0"
  sha256 "04dd4a355a933b7cb7cdc3c87efa822565308a176c2b5105f4e35a5655c80c13"

  url "https://github.com/banozz0/pilot/releases/download/v#{version}/Pilot-#{version}.dmg"
  name "Pilot"
  desc "Hyper key, tiling window manager and launcher"
  homepage "https://pilotformac.com/"

  livecheck do
    url "https://github.com/banozz0/pilot/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pilot.app"

  uninstall quit: "dev.banozz.pilot"

  zap trash: [
    "~/Library/Application Support/Pilot",
    "~/Library/Caches/dev.banozz.pilot",
    "~/Library/Caches/Pilot",
    "~/Library/HTTPStorages/dev.banozz.pilot",
    "~/Library/HTTPStorages/dev.banozz.pilot.binarycookies",
    "~/Library/Preferences/dev.banozz.pilot.plist",
    "~/Library/Saved Application State/dev.banozz.pilot.savedState",
  ]
end
