cask "bevia" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.3.87"
  sha256 arm:   "79e8d2a2ae7f4e9321ba7954c4e311d0cce7f5e0506cf93d14520e65cb5a7c7c",
         intel: "4b1b41893767cd8f475cc5feebc1e5cac4a64be180c500426811c710ed16a490"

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
