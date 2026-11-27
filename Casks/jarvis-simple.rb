cask "jarvis-simple" do
  version "0.1.0"
  sha256 "a90ff979085ac976aa5e06a7f8f47eb1f6c0e3513b194ba8973d62ea38e6ba51"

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
