cask "nativeterm" do
  version "1.0.0"
  sha256 "87a40a04ff913a7683bc2060fd07a5dd7d8a2a27538888fb328c7b962bcd0804"

  url "https://nativeterm.app/download/NativeTerm-#{version}.dmg"
  name "NativeTerm"
  desc "Arrange terminal windows with global hotkeys"
  homepage "https://nativeterm.app/"

  livecheck do
    url "https://nativeterm.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "NativeTerm.app"

  # A signal, not `quit:`, so uninstalling never asks for Automation permission (no AppleScript).
  uninstall signal: ["TERM", "app.nativeterm.NativeTerm"]

  # The license stays in the login Keychain (service "app.nativeterm.NativeTerm.license"), where zap can't reach.
  zap trash: [
    "~/Library/Application Support/NativeTerm",
    "~/Library/Caches/app.nativeterm.NativeTerm",
    "~/Library/HTTPStorages/app.nativeterm.NativeTerm",
    "~/Library/HTTPStorages/app.nativeterm.NativeTerm.binarycookies",
    "~/Library/Preferences/app.nativeterm.NativeTerm.plist",
    "~/Library/Saved Application State/app.nativeterm.NativeTerm.savedState",
  ]
end
