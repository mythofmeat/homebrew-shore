# frozen_string_literal: true

class Shore < Formula
  desc "Terminal chat client for the shore AI character engine"
  homepage "https://github.com/mythofmeat/shore"
  url "https://github.com/mythofmeat/shore.git",
      tag:      "v4.82.1",
      revision: "475085296a2ba83fd273261ea76644c99a96a75f"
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
