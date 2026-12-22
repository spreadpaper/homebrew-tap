cask "spreadpaper" do
  version "1.11.1"
  sha256 "c47202aeb0bec8048a595318f6c872ef02c4830f8ced4b6d6c167f1039b64f73"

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
