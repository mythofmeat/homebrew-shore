# frozen_string_literal: true

class Shore < Formula
  desc "Terminal chat client for the shore AI character engine"
  homepage "https://github.com/mythofmeat/shore"
  url "https://github.com/mythofmeat/shore.git",
      tag:      "v4.78.1",
      revision: "302456e0ed3709bb92cd9d8eca9043bb791c46f8"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "oven-sh/bun/bun" => :build

  def install
    cd "daemon" do
      system "bun", "install", "--frozen-lockfile"
      system "bun", "run", "build:shore"
      bin.install "dist/shore"
    end

    generate_completions_from_executable(bin/"shore", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shore --version")
  end
end
