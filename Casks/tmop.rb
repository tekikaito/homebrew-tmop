cask "tmop" do
  version "0.29.2"
  sha256 "48c6911a362add0cee469555d9b6bd9d5b0a0b9d1d53dc5bac92e7e2f7affa18"

  url "https://github.com/tekikaito/tmop/releases/download/v#{version}/TMOP-v#{version}-macos-universal.zip"
  name "TMOP"
  desc "Task Manager OverPowered: skinnable system monitor"
  homepage "https://tmop.dev/"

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
