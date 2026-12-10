cask "vogi" do
  version "0.1.0"
  sha256 "1d4516a706046be6d56ff7e4f9497910b8b46f67a591034d5deb0b4c8c649d7b"

  url "https://github.com/VachaganGrigoryan/Vogi/releases/download/v#{version}/Vogi-macOS-arm64.zip"
  name "Vogi"
  desc "Chats, spaces and voice and video calls"
  homepage "https://github.com/VachaganGrigoryan/Vogi"

  depends_on arch: :arm64
  depends_on macos: :big_sur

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
