# frozen_string_literal: true

class Shore < Formula
  desc "Terminal chat client for the shore AI character engine"
  homepage "https://github.com/mythofmeat/shore"
  url "https://github.com/mythofmeat/shore.git",
      tag:      "v4.81.2",
      revision: "30a67974f57eb1f641f01b91553d59ea3facddba"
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
