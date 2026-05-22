cask "keep-it@2" do
  version "2.8.6"
  sha256 "3a78a06ebf1831ee9239f91bd96a6d84cd896978221b7bc754cf2798a51b6e67"

  url "https://reinventedsoftware.com/keepit/downloads/KeepIt_#{version}.dmg"
  name "Keep It"
  desc "Notebook, scrapbook and organiser tool (version 2.x)"
  homepage "https://reinventedsoftware.com/keepit/"

  livecheck do
    url "https://reinventedsoftware.com/keepit/downloads/"
    regex(/KeepIt[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sonoma

  app "Keep It.app"

  zap trash: [
    "~/Library/Application Scripts/com.reinvented.KeepIt",
    "~/Library/Caches/com.reinvented.KeepIt",
    "~/Library/Containers/com.reinvented.KeepIt",
    "~/Library/Preferences/com.reinvented.KeepIt.plist",
  ]
end
