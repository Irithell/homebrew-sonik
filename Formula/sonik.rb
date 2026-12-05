class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "d36dcdde04eee80dc135180c64543956ebc677682f212be8cf48d8fcd8cc629e"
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
