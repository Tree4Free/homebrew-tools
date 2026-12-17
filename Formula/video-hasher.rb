class VideoHasher < Formula
  desc "Compute vPDQ perceptual hashes of videos"
  homepage "https://github.com/Tree4Free/video-hasher"
  version "0.1.1"
  license "MIT"

  on_macos do
    # One universal binary for Apple Silicon and Intel.
    url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.1/video-hasher-universal-apple-darwin.tar.gz"
    sha256 "f25a9e50ad6fd9eb0426b7c65cb0e40b014c02ad1522339511ba3ea442625abc"
  end

  on_linux do
    on_intel do
      url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.1/video-hasher-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13a0865de33916f57674fcd7db56e444bbbab782d5e0ebd030be5b3d0567f159"
    end
    on_arm do
      url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.1/video-hasher-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3070013164413946e837166d8ceabe60b34b22694b87d39aa7d2e6641679634f"
    end
  end

  # Video decoding shells out to ffmpeg and ffprobe.
  depends_on "ffmpeg"

  def install
    bin.install "video-hasher"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/video-hasher --version")

    system Formula["ffmpeg"].opt_bin/"ffmpeg", "-loglevel", "error", "-f", "lavfi",
           "-i", "testsrc=duration=2:size=128x128:rate=10", "clip.mp4"
    system bin/"video-hasher", "clip.mp4", "-o", "clip.vpdq"
    assert_path_exists testpath/"clip.vpdq"
  end
end
