cask "flobro" do
  version "1.3.0"
  sha256 "f8921400b11fda4d1059733cf1577a7f3130c2eab721df1c0d64398d37c5c866"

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
