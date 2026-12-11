cask "vogi" do
  version "0.2.0"
  sha256 "c8d09f081fcf20a0f6937fbdf6d13522308deef21e2c3859dec00701843b7108"

  url "https://github.com/VachaganGrigoryan/Vogi/releases/download/v#{version}/Vogi-macOS-arm64.zip"
  name "Vogi"
  desc "Chats, spaces and voice and video calls"
  homepage "https://github.com/VachaganGrigoryan/Vogi"

  depends_on arch: :arm64
  depends_on :macos

  app "Vogi.app"

  uninstall quit: "cc.notallow.vogi.desktop"

  zap trash: [
    "~/Library/Caches/cc.notallow.vogi.desktop",
    "~/Library/Preferences/cc.notallow.vogi.desktop.plist",
    "~/Library/WebKit/cc.notallow.vogi.desktop",
  ]

  caveats <<~EOS
    Vogi is not notarized: on first launch macOS blocks it. Open System Settings,
    then Privacy & Security, and click Open Anyway.
  EOS
end
