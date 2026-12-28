cask "pixelbudsbar" do
  version "1.2.1"
  sha256 "6ed2f214a77b7757abee23d573743d51c3f077eeb526b601de0ff76ffe9bfed1"

  url "https://github.com/mattiamonzo/PixelBudsBar-macOS/releases/download/v#{version}/PixelBudsBar.dmg"
  name "PixelBudsBar"
  desc "Lightweight macOS menu bar app to monitor and control Google Pixel Buds"
  homepage "https://github.com/mattiamonzo/PixelBudsBar-macOS"

  auto_updates true
  depends_on macos: :tahoe

  app "PixelBudsBar.app"

  zap trash: [
    "~/Library/Preferences/com.kshmlg.PixelBudsBar.plist",
    "~/Library/Caches/com.kshmlg.PixelBudsBar",
    "~/Library/Containers/com.kshmlg.PixelBudsBar",
  ]
end
