cask "deepseek-unchained" do
  version "2.2.16"
  sha256 "7883716ae0a7a33632a13343e935b290bc33eba454bd94645d4ff0b30c1fcd01"

  url "https://github.com/electricpipelines/deepseek-unchained-releases/releases/download/v#{version}/DeepSeek-Unchained.dmg",
      verified: "github.com/electricpipelines/deepseek-unchained-releases/"
  name "DeepSeek Unchained"
  name "ChatUnchained"
  desc "Curated local AI chat with Copper-to-Platinum tiers and optional uncensored mode"
  homepage "https://chatunchained.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "DeepSeek Unchained.app"

  zap trash: [
    "~/Library/Application Support/DeepSeek Unchained",
    "~/Library/Caches/com.electricpipelines.deepseekunchained",
    "~/Library/Preferences/com.electricpipelines.deepseekunchained.plist",
  ]
end
