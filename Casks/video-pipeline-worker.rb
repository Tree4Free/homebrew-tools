cask "video-pipeline-worker" do
  version "0.1.0,120"
  sha256 "b8eb8bf5e10aa6288c394eb5d90c9077199bfe177fb76dbd83db1c623f461c21"

  url "https://github.com/Tree4Free/video-pipeline/releases/download/worker-app-v#{version.csv.first}-build.#{version.csv.second}/VideoPipelineWorker-macos-arm64.zip"
  name "Video Pipeline Worker"
  desc "Menu bar app that hashes videos for a Video Pipeline server"
  homepage "https://github.com/Tree4Free/video-pipeline/tree/main/macos-app"

  livecheck do
    skip "Updated by the release job of the video-pipeline macOS App workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Video Pipeline Worker.app"

  # The app is signed ad hoc and not notarized, so Gatekeeper would block the first start of a
  # quarantined copy. This tap only ships builds from the video-pipeline release workflow.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Video Pipeline Worker.app"]
  end

  uninstall quit: "com.tree4free.vp-hash-worker"

  zap trash: [
    "~/Library/Logs/Video Pipeline Worker",
    "~/Library/Logs/VP Hash Worker",
    "~/Library/Preferences/com.tree4free.vp-hash-worker.plist",
  ]
end
