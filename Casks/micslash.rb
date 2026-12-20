cask "micslash" do
  version "0.1.5"
  sha256 "d5ab508152f4c84e44cf3f16c41518a37883535e0e2e87f8b6d5946f6171a4ce"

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
