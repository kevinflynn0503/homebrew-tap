cask "align" do
  version "0.1.1"
  sha256 "aba968411ec400a77d15c3ed4f51c812d27db54156c045b94e38ff5d0bde44be"

  url "https://github.com/kevinflynn0503/align/releases/download/v#{version}/Align-mac-arm64.dmg",
      verified: "github.com/kevinflynn0503/align/"
  name "Align"
  desc "Local Git worktree workbench for parallel AI coding agents"
  homepage "https://align-site.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Align.app"

  uninstall quit: "com.align.desktop"

  zap trash: [
    "~/.align",
    "~/Library/Application Support/Align",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.align.desktop.sfl*",
    "~/Library/Caches/com.align.desktop",
    "~/Library/Caches/com.align.desktop.ShipIt",
    "~/Library/HTTPStorages/com.align.desktop",
    "~/Library/Logs/Align",
    "~/Library/Preferences/ByHost/com.align.desktop.ShipIt.*.plist",
    "~/Library/Preferences/com.align.desktop.plist",
    "~/Library/Saved Application State/com.align.desktop.savedState",
  ]
end
