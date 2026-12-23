cask "spreadpaper" do
  version "1.12.0"
  sha256 "e69516493472e3d68d91c01c098deef91d5dccbd97e54cb1e0ac8e074e2ebc64"

  url "https://github.com/spreadpaper/SpreadPaper/releases/download/v#{version}/SpreadPaper.zip"
  name "SpreadPaper"
  desc "Spread wallpapers across multiple displays"
  homepage "https://spreadpaper.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "SpreadPaper.app"

  zap trash: [
    "~/Library/Application Scripts/com.cattlea.SpreadPaper",
    "~/Library/Application Support/SpreadPaper",
    "~/Library/Containers/com.cattlea.SpreadPaper",
  ]
end
