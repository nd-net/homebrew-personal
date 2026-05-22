# Barco ClickShare Desktop App.
#
# WARNING — this cask is unlikely to install successfully out of the box.
# Kept in the tap as documentation of an intended part of the local setup;
# treat it as a record rather than a working installer. Three issues to be
# aware of, in roughly increasing order of unfixability:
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
#      minutes after issue. There is no stable, unauthenticated download
#      URL we can pin to. The `url` below is the SAS URL captured at the
#      timestamp in this file's git history; it WILL be expired by the
#      time you read this.
#
#   3. Soundflower bundle. The dmg also ships `Soundflower.pkg` (an
#      unmaintained kernel-extension audio router). This cask only installs
#      ClickShare.app and ignores Soundflower; install it manually from the
#      mounted dmg if you actually need it.
#
# To refresh and use this cask:
#   - Visit https://www.barco.com/en/support/software/R3306192 in a browser.
#   - Start the download; grab the real signed URL from the network panel.
#   - Update `version`, `sha256`, and `url` below, then `brew reinstall`
#     within ~5 minutes.

cask "clickshare" do
  version "4.50.0.15"
  sha256 "30d22d6783542aa4071a1397744c6ab50df47fb57d3290c4fdb4230ceaa447d8"

  url "https://securefiles.barco.com/tde/Active/SoftwareFiles/ApplicationSoftware/R3306192_71_ApplicationSw.zip?t=jcCULn5xhPAnBj23PWx9HNfxiTzgmHa892jGxSu%2btRo%3d&e=1779439189879&sv=2024-11-04&spr=https&st=2026-05-22T08%3A34%3A49Z&se=2026-05-22T08%3A39%3A49Z&sr=f&sp=r&sig=8FYiH%2Bf1hXKIeD9tJNvoDa4%2F3RyFmLKZ3ZoeFksw6dE%3D",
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
    ClickShare is currently an x86_64-only binary and requires Rosetta 2 on
    Apple Silicon. Install Rosetta with:

      softwareupdate --install-rosetta --agree-to-license

    Apple plans to drop Rosetta in macOS 27, at which point this cask will
    stop working until Barco ships a native Apple Silicon build.
  EOS
end
