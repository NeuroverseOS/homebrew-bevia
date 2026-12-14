cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.91"
  sha256 arm:   "50804edd8ba16daef5421f4e4cf70b5aa723b22a3da03b64d3ff37ebd3a91a2e",
         intel: "f653e36c45e74738a14347befdab4866316b04882c2a7885c078b3130cfbb38a"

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
