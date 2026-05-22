# Barco ClickShare Desktop App.
#
# This cask requires a MANUAL DOWNLOAD step before `brew install` — see the
# `caveats` block at the bottom for the exact recipe. Three reasons it can't
# just run end-to-end:
#
#   1. Intel-only binary. As of v4.50.0.15 (released 2026-05-18), Barco still
#      ships an x86_64-only build; verified with `lipo -archs` on the bundled
#      `ClickShare.app/Contents/MacOS/ClickShare`. Runs on Apple Silicon via
#      Rosetta 2 only. Apple drops Rosetta in macOS 27 — at that point this
#      cask stops working until Barco ships their announced native ARM build.
#      See https://www.barco.com/en/support/knowledge-base/15958
#
#   2. Download URL is short-lived. Barco serves the installer behind a
#      Cloudflare JS challenge on `securefiles.barco.com`, and the link
#      handed out by the support page is an Azure SAS URL that expires ~5
#      minutes after issue. There is no stable, unauthenticated URL we can
#      pin to, so Homebrew cannot fetch it directly.
#
#   3. Soundflower bundle. The dmg also ships `Soundflower.pkg` (an
#      unmaintained kernel-extension audio router). This cask only installs
#      ClickShare.app and ignores Soundflower; install it manually from the
#      mounted dmg if you actually need it.

cask "clickshare" do
  version "4.50.0.15"
  sha256 "30d22d6783542aa4071a1397744c6ab50df47fb57d3290c4fdb4230ceaa447d8"

  # The URL is documented for reference only — it is a Cloudflare-fronted Azure
  # SAS link that expires within minutes of issue and cannot be re-used.
  # Homebrew skips the download entirely once the matching file is staged in
  # its cache (see the caveats block).
  url "https://securefiles.barco.com/tde/Active/SoftwareFiles/ApplicationSoftware/R3306192_71_ApplicationSw.zip",
      verified: "securefiles.barco.com/tde/Active/SoftwareFiles/ApplicationSoftware/"
  name "ClickShare"
  desc "Barco ClickShare Desktop App for wireless presentation and conferencing"
  homepage "https://www.barco.com/en/clickshare"

  # No livecheck: download URL is not directly fetchable (Cloudflare + SAS).
  # Track new releases manually via:
  # https://www.barco.com/en/support/software/R3306192

  depends_on macos: :big_sur
  container nested: "ClickShare_Setup.dmg"

  app "ClickShare.app"

  zap trash: [
    "~/Library/Application Support/ClickShare",
    "~/Library/Caches/com.barco.ClickShare",
    "~/Library/Preferences/com.barco.ClickShare.plist",
    "~/Library/Saved Application State/com.barco.ClickShare.savedState",
  ]

  caveats <<~EOS
    ClickShare's installer is not directly fetchable (signed URL behind a
    Cloudflare challenge). To install this cask:

      1. Open the Barco download page in a browser:
           https://www.barco.com/en/support/software/R3306192

      2. Download "ClickShare Desktop App Mac DMG" — you'll get a file
         named `R3306192_71_ApplicationSw.zip`. This cask is pinned to
         v#{version}; for a newer release, first update `version` and
         `sha256` in the cask file (see `brew edit --cask
         nd-net/personal/clickshare`).

      3. Move the downloaded zip into Homebrew's cache so brew skips the
         network step on install:

           mv ~/Downloads/R3306192_71_ApplicationSw.zip \\
              "$(brew --cache --cask clickshare)"

      4. Run the install:

           brew install --cask nd-net/personal/clickshare

    Apple Silicon note: ClickShare is currently an x86_64-only binary and
    requires Rosetta 2 on Apple Silicon. Install Rosetta with:

      softwareupdate --install-rosetta --agree-to-license

    Apple plans to drop Rosetta in macOS 27, at which point this cask will
    stop working until Barco ships a native Apple Silicon build.
  EOS
end
