cask "cookrew" do
  arch arm: "-arm64"

  version "0.8.239"
  sha256 arm:   "c4a731fc61bac8251f6085d57464412de4abca4d9682af8a0b11c31609e5cfc6",
         intel: "f27d109f5df9c61a68932b4c6ec8dc6e79baec13b46cf0f81675191229900610"

  url "https://github.com/cookrew/cookrew-app/releases/download/v#{version}/Cookrew-#{version}#{arch}-mac.zip"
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
