cask "video-pipeline-worker" do
  version "0.1.0,128"
  sha256 "69d53c57278c712662b3ef7f1898b0457be70cf2a12d587f26b6d9baed8456b8"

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
