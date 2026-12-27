cask "pixelbudsbar" do
  version "1.2.0"
  sha256 "d8d65ea5b189f500d93ac5bebd223e59e174929a9a2747a60611249cabce3b6c"

  url "https://github.com/mattiamonzo/PixelBudsBar-macOS/releases/download/v#{version}/PixelBudsBar.dmg"
  name "PixelBudsBar"
  desc "Lightweight macOS menu bar app to monitor and control Google Pixel Buds"
  homepage "https://github.com/mattiamonzo/PixelBudsBar-macOS"

  auto_updates true
  depends_on macos: :tahoe

  app "PixelBudsBar.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "/Applications/PixelBudsBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.mattiamonzo.PixelBudsBar.plist",
    "~/Library/Caches/com.mattiamonzo.PixelBudsBar",
  ]
end
