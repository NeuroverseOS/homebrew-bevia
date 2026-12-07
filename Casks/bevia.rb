cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.84"
  sha256 arm:   "c0f6f91c96673965bad508d5cd5fcbe397d358db2505bb65e68143ac61a32288",
         intel: "d5ad2b04ba8ba4c4a8804ae94e3be9c9d8752c3dda80eef71ea0024c52a5b3f6"

  url "https://github.com/NeuroverseOS/bevia-releases/releases/download/desktop-v#{version}/Bevia-#{arch}.dmg",
      verified: "github.com/NeuroverseOS/bevia-releases/"
  name "Bevia"
  desc "Keeps the meaning of your notes, chats and files on your computer, for any AI"
  homepage "https://bevia.co/"

  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Bevia.app"

  # Your Worlds live in ~/Library/Application Support/com.bevia.capture and are never removed here.
  zap trash: [
    "~/Library/Caches/com.bevia.capture",
    "~/Library/Preferences/com.bevia.capture.plist",
    "~/Library/WebKit/com.bevia.capture",
  ]
end
