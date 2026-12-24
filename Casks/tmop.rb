cask "tmop" do
  version "0.25.1"
  sha256 "4ca0af13829fdc6cada158ed075bab0d669a10c69dd971c883439a94d1666ebc"

  url "https://github.com/tekikaito/tmop/releases/download/v#{version}/TMOP-v#{version}-macos-universal.zip"
  name "TMOP"
  desc "Task Manager OverPowered: skinnable system monitor"
  homepage "https://tekikaito.github.io/tmop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "TMOP.app"

  # TMOP is not notarized; like the install command, start it without the "could not verify" prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/TMOP.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/TMOP"
end
