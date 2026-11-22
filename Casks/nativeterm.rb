cask "nativeterm" do
  version "1.0.1"
  sha256 "e9ca2efc91de67945472a1c3020b972fda6e9d56ebfffc2951dc2ac8a0488a0b"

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
