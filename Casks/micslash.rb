cask "micslash" do
  version "0.1.3"
  sha256 "2b2ab82dcf250b0ec3b28ce880fb591d825155b058a222c1cbbbad71e2c129ab"

  url "https://github.com/okradze/micslash/releases/download/v#{version}/MicSlash.dmg"
  name "MicSlash"
  desc "Menu bar app to mute every microphone with one shortcut"
  homepage "https://github.com/okradze/micslash"

  depends_on macos: ">= :ventura"

  app "MicSlash.app"

  uninstall quit: "com.okradze.micslash"

  zap trash: "~/Library/Preferences/com.okradze.micslash.plist"

  caveats "MicSlash isn't notarized yet. If macOS blocks it, open System Settings > Privacy & Security and click Open Anyway."
end
