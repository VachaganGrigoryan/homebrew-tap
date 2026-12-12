cask "vogi" do
  version "0.4.1"
  sha256 "5b99c792f085a892e3e435debb8f9bf45aac9df4ee6f2ea4344db5bda6072bfd"

  url "https://github.com/VachaganGrigoryan/Vogi/releases/download/v#{version}/Vogi-macOS-arm64.zip"
  name "Vogi"
  desc "Chats, spaces and voice and video calls"
  homepage "https://vogi.am/"

  depends_on arch: :arm64
  depends_on :macos

  app "Vogi.app"

  uninstall quit: "am.vogi.desktop"

  zap trash: [
    "~/Library/Caches/am.vogi.desktop",
    "~/Library/Caches/cc.notallow.vogi.desktop",
    "~/Library/Preferences/am.vogi.desktop.plist",
    "~/Library/Preferences/cc.notallow.vogi.desktop.plist",
    "~/Library/WebKit/am.vogi.desktop",
    "~/Library/WebKit/cc.notallow.vogi.desktop",
  ]

  caveats <<~EOS
    Vogi is not notarized: on first launch macOS blocks it. Open System Settings,
    then Privacy & Security, and click Open Anyway.
  EOS
end
