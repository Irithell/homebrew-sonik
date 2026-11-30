class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "685ee6dc8e7662ef845cb55cc58497596cc0eb6558a6ddc634c652aadf44b7ab"
  license "MIT"

  depends_on "go" => :build
  depends_on "chromaprint"
  depends_on "ffmpeg"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/sonik"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sonik version")
  end
end
