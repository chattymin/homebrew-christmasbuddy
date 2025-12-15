cask "christmas-buddy" do
  version "1.1.0"
  sha256 :no_check

  url "https://github.com/chattymin/ChristmasBuddy/releases/download/v#{version}/ChristmasBuddy-v#{version}.dmg"
  name "Christmas Buddy"
  desc "Cute Christmas desktop companion for macOS"
  homepage "https://chattymin.github.io/ChristmasBuddy/"

  app "ChristmasBuddy.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ChristmasBuddy.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.christmas.buddy.plist",
    "~/Library/Caches/com.christmas.buddy",
  ]
end
