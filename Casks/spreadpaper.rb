cask "spreadpaper" do
  version "1.14.0"
  sha256 "95fa6cb1e8d6e100a3fb5caa5b5a3eacce1bfc9ad80535888af51671466a2bdd"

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
