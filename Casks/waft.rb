# .github/workflows/update.yml keeps version and sha256 current.
cask "waft" do
  version "0.12.0"
  sha256 "ffb09515bd10ea4c1399827af074f8b156efcf7aecdc8d897f57b207d37d954c"

  url "https://github.com/Today20092/waft/releases/download/v#{version}/Waft_#{version}_universal.dmg",
      verified: "github.com/Today20092/waft/"
  name "Waft"
  desc "Send files between devices and to anyone, directly and encrypted"
  homepage "https://usewaft.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Waft updates itself in place, so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on :macos

  app "Waft.app"

  # Waft isn't notarized yet, so macOS would refuse the first launch. Remove
  # this once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Waft.app"],
        writable_paths: ["Waft.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/app.usewaft.desktop",
    "~/Library/Caches/app.usewaft.desktop",
    "~/Library/Logs/app.usewaft.desktop",
    "~/Library/Preferences/app.usewaft.desktop.plist",
    "~/Library/Saved Application State/app.usewaft.desktop.savedState",
    "~/Library/WebKit/app.usewaft.desktop",
  ]
end
