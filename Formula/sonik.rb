class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "85f955e661fba2a7eed7e1f3862ad44f6e58b7c71e78a401155440b1cd51c0eb"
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
