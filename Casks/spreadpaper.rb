cask "spreadpaper" do
  version "1.15.0"
  sha256 "9bdb64ba740aaa7dbaf4371b698c54444d78bc91359bc4242e1da0d4c54126c0"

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
