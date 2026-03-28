cask "cleanbar" do
  version "1.0.0"
  sha256 "aeb9c0c8c1f8e36c32c1545713af14df5b24d0f52d0ce43b41fadbbc4e029cbe"

  url "https://github.com/bzantium/cleanbar/releases/download/v#{version}/CleanBar.zip"
  name "CleanBar"
  desc "Lightweight macOS utility to hide menu bar icons"
  homepage "https://github.com/bzantium/cleanbar"

  app "CleanBar.app"

  zap trash: [
    "~/Library/Preferences/com.cleanbar.app.plist",
  ]
end
