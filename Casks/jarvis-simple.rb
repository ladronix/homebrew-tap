cask "jarvis-simple" do
  version "0.2.0"
  sha256 "f83c138fe34b049f2dd576e3af34b87311c9313671215ca47140d5a694af2dbc"

  url "https://github.com/ladronix/jarvis-simple/releases/download/v#{version}/JarvisSimple-#{version}-arm64.dmg"
  name "Jarvis Simple"
  desc "On-device voice transcription that types at the cursor"
  homepage "https://github.com/ladronix/jarvis-simple"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Jarvis.app"

  uninstall quit: "com.ladronix.jarvis"

  zap trash: [
    "~/Library/Application Support/FluidAudio",
    "~/Library/Application Support/Jarvis",
    "~/Library/Caches/com.ladronix.jarvis",
    "~/Library/HTTPStorages/com.ladronix.jarvis",
    "~/Library/Preferences/com.ladronix.jarvis.plist",
  ]
end
