cask "cookrew" do
  arch arm: "-arm64"

  version "0.8.249"
  sha256 arm:   "5b2c20b50dd2d9d600f550b5a9386228a31111e8ff173260bd60cbe3f5a7355c",
         intel: "ec855688d5b632bc37af4c88896f66626f3908524a0b62e336d53808daea9edd"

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
