class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.2.4.tar.gz"
  sha256 "ccfd358e62381f0fac9bb17079894037bde7e5241d333a274bb9168f5ad34a0d"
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
