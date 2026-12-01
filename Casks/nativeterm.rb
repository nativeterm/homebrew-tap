cask "nativeterm" do
  version "1.1.0"
  sha256 "acb324e80d95f4aeb6f6bd2bc171e10c4ca777c93c191499b36b18197a3a1335"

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

  # Session history adds four lines to ~/.zshrc. A cask can't safely edit someone's shell config, so it says so;
  # the lines do nothing once the app's data is gone (they only source a file if it exists).
  caveats <<~EOS
    If you turned on Session History, turn it off in NativeTerm › Settings before uninstalling,
    so NativeTerm removes its lines from ~/.zshrc. Otherwise you can delete the block between
    "# >>> NativeTerm session history >>>" and "# <<< NativeTerm session history <<<" yourself.
  EOS
end
