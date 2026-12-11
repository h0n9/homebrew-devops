class OhMyGraph < Formula
  desc "MCP-compatible knowledge graph server with HTTP transport and in-memory caching"
  homepage "https://github.com/h0n9/oh-my-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.21.0/oh-my-graph_darwin_arm64.tar.gz"
      sha256 "8cd8932f72b09bc2c084d64e94714d25d62104e2f46c4940179de2cb1bed58cc" # darwin_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.21.0/oh-my-graph_darwin_amd64.tar.gz"
      sha256 "df9273e9d1070bc9c9d819f73cfe65b0617227f153df18cbd2b265627d3b480f" # darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.21.0/oh-my-graph_linux_arm64.tar.gz"
      sha256 "b8d06b13eac7b05f5df1cf488128bbcd39ede31e191e05961b40c6ae5a243ceb" # linux_arm64
    end
    on_intel do
      url "https://github.com/h0n9/oh-my-graph/releases/download/v0.21.0/oh-my-graph_linux_amd64.tar.gz"
      sha256 "e25a8dedb30ee9edbbfeaf2bdf72257eb36cc4c9528a8fa07fd7b50ddd40090a" # linux_amd64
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
