# frozen_string_literal: true

cask "localhost-control-center" do
  version "0.3.0"
  sha256 "d0a9feb2307c938b4b17a34e1ea4400ccf7262983fa9ac2e37c94e743a9166d7"

  url "https://github.com/HimanshuKumar17052001/localhost-control-center/releases/download/v#{version}/LocalhostControlCenter-#{version}.dmg"
  name "Localhost Control Center"
  desc "Notch utility for ports, containers, commands and cluster context"
  homepage "https://github.com/HimanshuKumar17052001/localhost-control-center"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "LocalhostControlCenter.app"

  uninstall quit: "dev.localhostcontrolcenter.app"

  zap trash: [
    "~/Library/Application Support/LocalhostControlCenter",
    "~/Library/Preferences/dev.localhostcontrolcenter.app.plist",
  ]

  caveats <<~EOS
    Localhost Control Center is signed ad hoc and not notarized, so macOS
    blocks its first launch, and the first launch after each update. Open it
    once, then click Open Anyway in System Settings > Privacy & Security, or run:
      xattr -dr com.apple.quarantine #{appdir}/LocalhostControlCenter.app

    For command toasts and the production check, choose Set Up zsh Hook in
    the app's menu bar item. It shows the one line it adds to ~/.zshrc and
    saves a copy of the file first. Nothing needs to be pasted.
  EOS
end
