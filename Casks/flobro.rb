cask "flobro" do
  version "1.2.1"
  sha256 "3eb34e9b8d8eaf0701788df4abdc6d5fe7cd47efcd35953e50942e5b9f073fb6"

  url "https://github.com/flobro/flobro-app/releases/download/v#{version}/Flobro_#{version}_universal.dmg"
  name "Flobro"
  desc "Floating browser window, always on top, zero interface until you hover"
  homepage "https://flobro.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Flobro.app"

  zap trash: [
    "~/Library/Application Support/app.flobro.desktop",
    "~/Library/Caches/app.flobro.desktop",
    "~/Library/Preferences/app.flobro.desktop.plist",
    "~/Library/Saved Application State/app.flobro.desktop.savedState",
    "~/Library/WebKit/app.flobro.desktop",
  ]
end
