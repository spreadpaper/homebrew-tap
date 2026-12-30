cask "spreadpaper" do
  version "1.16.0"
  sha256 "7cf6a95de0b9be5c3d5d61436ae64cb94df8a66fbe85c2f086e0559925c67da4"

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
