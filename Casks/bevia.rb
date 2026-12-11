cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.90"
  sha256 arm:   "0f6a8684c5e91e2068fccd20340f01ebf00bbb62093dc8da6c56e201dce1a765",
         intel: "ee7d6df25c1874d60c2d64e894bc39bf1a3a6a544d9f04f6d703efe73764bf2b"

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
