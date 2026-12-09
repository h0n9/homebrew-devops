class OhMyGraph < Formula
  desc "MCP-compatible knowledge graph server with HTTP transport and in-memory caching"
  homepage "https://github.com/h0n9/oh-my-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.20.0/oh-my-graph_darwin_arm64.tar.gz"
      sha256 "49c7b6923dc459a7d7063da14b138ed99c35c57265915eee56d08f70c70143de" # darwin_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.20.0/oh-my-graph_darwin_amd64.tar.gz"
      sha256 "fa3672ff3cd4a31515abf4536ebc990624b4817d73041f24cba55878fe499a8c" # darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.20.0/oh-my-graph_linux_arm64.tar.gz"
      sha256 "859971a08409ef744ac7e9654019a69dfa51c75e8f45efffb14b9da4b84786af" # linux_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.20.0/oh-my-graph_linux_amd64.tar.gz"
      sha256 "da9074c9a79e6292dc435459e70fd9a53f6c83eca61cfde1c61691d2dcf0e3d1" # linux_amd64
    end
  end

  def install
    bin.install "oh-my-graph"
  end

  service do
    run [opt_bin/"oh-my-graph", "--port", "7780"]
    keep_alive true
    log_path var/"log/oh-my-graph.log"
    error_log_path var/"log/oh-my-graph.log"
  end

  test do
    port = free_port
    pid = fork { exec bin/"oh-my-graph", "--port", port.to_s, "--data", testpath.to_s }
    sleep 1
    assert_match "oh-my-graph", shell_output("curl -sf http://localhost:#{port}/")
  ensure
    Process.kill("TERM", pid)
    Process.wait(pid)
  end
end
