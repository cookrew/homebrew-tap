cask "cookrew" do
  arch arm: "-arm64"

  version "0.8.37"
  sha256 arm:   "831fde5d21fce3d1852a01a059f8394da3dd563345392f59e3b34c848b831787",
         intel: "5edd2e8a764052a29a2be0f807d4fd71ae43765feb89953edff5a664c53a6aa4"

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
