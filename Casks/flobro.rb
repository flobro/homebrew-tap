cask "flobro" do
  version "1.0.1"
  sha256 "514cc8f04475a48da8bab56eba514f52884dec306eda709882f792a3e9764189"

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
