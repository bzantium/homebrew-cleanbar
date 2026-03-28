cask "cleanbar" do
  version "1.0.0"
  sha256 "a98ffbf77af53df04ecc63669334548fd677f4fe5efe18fe64fff4bfdd795ebc"

  url "https://github.com/bzantium/cleanbar/releases/download/v#{version}/CleanBar.zip"
  name "CleanBar"
  desc "Lightweight macOS utility to hide menu bar icons"
  homepage "https://github.com/bzantium/cleanbar"

  app "CleanBar.app"

  zap trash: [
    "~/Library/Preferences/com.cleanbar.app.plist",
  ]
end
