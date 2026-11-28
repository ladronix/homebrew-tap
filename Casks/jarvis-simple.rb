cask "jarvis-simple" do
  version "0.1.1"
  sha256 "effce80a22fb0588b35ca56ab8bd29035d701a9aab6399caac022badb8176488"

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
