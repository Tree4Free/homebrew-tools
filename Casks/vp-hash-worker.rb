cask "vp-hash-worker" do
  version "0.1.0,117"
  sha256 "cdbda4e97899463ff6a09f1012c7883a476e8d0a1dac0e21baca984fa9ab76cf"

  url "https://github.com/Tree4Free/video-pipeline/releases/download/hash-worker-app-v#{version.csv.first}-build.#{version.csv.second}/VPHashWorker-macos-arm64.zip"
  name "VP Hash Worker"
  desc "Menu bar app that hashes videos for a Video Pipeline server"
  homepage "https://github.com/Tree4Free/video-pipeline/tree/main/macos-app"

  livecheck do
    skip "Updated by the release job of the video-pipeline macOS App workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "VPHashWorker.app"

  # The app is signed ad hoc and not notarized, so Gatekeeper would block the first start of a
  # quarantined copy. This tap only ships builds from the video-pipeline release workflow.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/VPHashWorker.app"]
  end

  uninstall quit: "com.tree4free.vp-hash-worker"

  zap trash: [
    "~/Library/Logs/VP Hash Worker",
    "~/Library/Preferences/com.tree4free.vp-hash-worker.plist",
  ]
end
