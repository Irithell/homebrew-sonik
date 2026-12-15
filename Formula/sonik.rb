class Sonik < Formula
  desc "Chromaprint acoustic fingerprinting and PCM signal extraction CLI"
  homepage "https://github.com/Irithell/sonik"
  url "https://github.com/Irithell/sonik/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "28f8e4143d6ee70c05b802277776de675856b49283bfc66184180f8d203bdc98"
  license "MIT"

  depends_on "go" => :build
  depends_on "chromaprint"
  depends_on "ffmpeg"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version} -X main.updateMode=managed -X main.packageManager=homebrew"), "./cmd/sonik"
    generate_completions_from_executable(bin/"sonik", "completions")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sonik version")
    assert_match "complete", shell_output("#{bin}/sonik completions bash")
  end
end
