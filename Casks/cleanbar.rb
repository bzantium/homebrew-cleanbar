cask "cleanbar" do
  version "1.0.0"
  sha256 "d2f369880828afeb0a1e457e1550c67f43e36f8050aa5a76a285ca948c2f519c"

  url "https://github.com/bzantium/cleanbar/releases/download/v#{version}/CleanBar.zip"
  name "CleanBar"
  desc "Lightweight macOS utility to hide menu bar icons"
  homepage "https://github.com/bzantium/cleanbar"

  app "CleanBar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/CleanBar.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.cleanbar.app.plist",
  ]
end
