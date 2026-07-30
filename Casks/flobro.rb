cask "flobro" do
  version "1.3.1"
  sha256 "9752de6997d55e1bf25423c3209b9c329a76b70bc5617cd5a9ae921efb269965"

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
