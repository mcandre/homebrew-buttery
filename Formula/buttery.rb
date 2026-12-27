class Buttery < Formula
    desc "looping video editor"
    homepage "https://github.com/mcandre/buttery"
    url "https://github.com/mcandre/buttery/archive/refs/heads/main.tar.gz"
    license "0BSD"
    head "https://github.com/mcandre/buttery.git", branch: "main"

    depends_on "go" => :build

    def install
        system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/buttery"
        man1.install "man/man1/buttery.1"
    end

    test do
        assert_match version.to_s, shell_output("#{bin}/buttery -version")
    end
end
