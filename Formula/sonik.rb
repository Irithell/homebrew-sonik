class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "cc4ed25e2388fcb01e2a8a79d03794700384014e09e17eaa0269f26088ad4681"
  license "MIT"

  depends_on "go" => :build
  depends_on "chromaprint"
  depends_on "ffmpeg"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version} -X main.updateMode=managed -X main.packageManager=homebrew"), "./cmd/sonik"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sonik version")
  end
end
