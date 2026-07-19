cask "flobro" do
  version "1.1.0"
  sha256 "bbfd55f2eb4d147d3b28ebdb7b4e2b9aa264e370a1b5be7483cf96f217bf975e"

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
