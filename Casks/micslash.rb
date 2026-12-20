cask "micslash" do
  version "0.1.4"
  sha256 "e17b390774d829fdc7eca4890cbf299903761eaf15565dc1d70c6ae7f803810e"

  url "https://github.com/okradze/micslash/releases/download/v#{version}/MicSlash.dmg"
  name "MicSlash"
  desc "Menu bar app to mute every microphone with one shortcut"
  homepage "https://github.com/okradze/micslash"

  depends_on macos: :ventura

  app "MicSlash.app"

  # Unnotarized builds need their quarantine flag cleared, or Gatekeeper refuses them.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MicSlash.app"]
  end

  uninstall quit: "com.okradze.micslash"

  zap trash: "~/Library/Preferences/com.okradze.micslash.plist"

  caveats "MicSlash isn't notarized. This cask clears its quarantine flag so macOS opens it."
end
