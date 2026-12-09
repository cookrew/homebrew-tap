cask "cookrew" do
  arch arm: "-arm64"

  version "0.8.34"
  sha256 arm:   "d8cbf353922ac6556ef249f4497b4f9b01253563303c7d1125c1bf10dac1386a",
         intel: "ad62c7a3d2eb43f84cfc39f19189eb37858803fd099b6ec4cfa5e61838f8dc6e"

  url "https://github.com/cookrew/cookrew-app/releases/download/v#{version}/Cookrew-#{version}#{arch}-mac.zip",
      verified: "github.com/cookrew/cookrew-app/"
  name "Cookrew"
  desc "Canvas where a crew of coding agents works across devices"
  homepage "https://cookrew.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; brew upgrade leaves it alone unless --greedy.
  auto_updates true
  depends_on macos: :ventura

  app "Cookrew.app"

  # Cookrew has no Developer ID yet, and brew quarantines what it downloads, so
  # Gatekeeper would stop the app ("Apple could not verify..."). The zip's checksum
  # above is what is trusted. postflight, not postflight_steps: the steps DSL runs
  # no command (Homebrew 7), and this is the one way to lift the flag.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Cookrew.app"]
  end

  uninstall quit: "dev.cookrew.app"

  zap trash: [
    "~/Library/Application Support/cookrew",
    "~/Library/Caches/dev.cookrew.app",
    "~/Library/Preferences/dev.cookrew.app.plist",
    "~/Library/Saved Application State/dev.cookrew.app.savedState",
  ]
end
