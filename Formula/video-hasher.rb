class VideoHasher < Formula
  desc "Compute vPDQ perceptual hashes of videos"
  homepage "https://github.com/Tree4Free/video-hasher"
  version "0.1.0"
  license "MIT"

  on_macos do
    # One universal binary for Apple Silicon and Intel.
    url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.0/video-hasher-universal-apple-darwin.tar.gz"
    sha256 "1410db3757fcc02251119ccda01fbd8fdfc165759cc0d675c165d91e232876ba"
  end

  on_linux do
    on_intel do
      url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.0/video-hasher-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cca1180859a47a1058a2646dd315cdbfb6e291b6532047d0fbdff30f3c282310"
    end
    on_arm do
      url "https://github.com/Tree4Free/video-hasher/releases/download/v0.1.0/video-hasher-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6710667b61ce26033a02e596f95a6a47a1ecb98e9060d500e2b30c386f2b096b"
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
