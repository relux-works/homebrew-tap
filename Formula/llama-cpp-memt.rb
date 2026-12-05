# frozen_string_literal: true

# Audited isolated fork of kabedayo/llama.cpp-memt installed as llama-server-memt.
class LlamaCppMemt < Formula
  desc "Isolated llama.cpp fork with MemT memory (installed as llama-server-memt)"
  homepage "https://github.com/kabedayo/llama.cpp-memt"
  # Verified Relux Works audit fork pinned to upstream kabedayo/llama.cpp-memt commit 60a5fc4429.
  url "https://github.com/relux-works/llama.cpp-memt/archive/60a5fc4429b6b61f9dc1ad9186e2232f8d21ce0c.tar.gz"
  version "0.0.1-memt.60a5fc4"
  sha256 "fc16fa9f51928e2f52b81d73f660e281e99dc313a5b6a9aed0385a83f28167f4"
  license "MIT"

  depends_on "cmake" => :build

  def install
    args = %w[
      -DBUILD_SHARED_LIBS=OFF
      -DGGML_NATIVE=OFF
      -DLLAMA_ALL_WARNINGS=OFF
      -DLLAMA_BUILD_TESTS=OFF
      -DLLAMA_BUILD_EXAMPLES=OFF
      -DLLAMA_BUILD_TOOLS=ON
      -DLLAMA_BUILD_SERVER=ON
      -DLLAMA_BUILD_APP=OFF
      -DLLAMA_BUILD_UI=OFF
      -DLLAMA_USE_PREBUILT_UI=OFF
      -DLLAMA_OPENSSL=OFF
    ]
    if OS.mac?
      args << "-DGGML_METAL=ON"
      args << "-DGGML_METAL_EMBED_LIBRARY=ON"
    end

    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args(install_prefix: libexec)
    system "cmake", "--build", "build", "--target", "llama-server", "--parallel"

    # Install under a dedicated name so stock `brew install llama.cpp` (`llama-server`)
    # is NEVER overwritten or conflicted with.
    libexec.install "build/bin/llama-server" => "llama-server-memt"
    bin.install_symlink libexec/"llama-server-memt"
    doc.install "MEMT.md", "LICENSE"
  end

  def caveats
    <<~EOS
      Installed as `llama-server-memt` so stock `llama.cpp` (`llama-server`) stays untouched.
      Upstream author: kabedayo / kabe0515 (https://github.com/kabedayo/llama.cpp-memt)
      Audited fork:    https://github.com/relux-works/llama.cpp-memt @ 60a5fc4429

      Example usage with a MemT sidecar pulled via `wsp`:
        llama-server-memt -m <base.gguf> --memt <memt.gguf> --memt-state-file state.gguf -ngl 99 --port 8080
      Then open http://127.0.0.1:8080/memt
    EOS
  end

  test do
    help_out = shell_output("#{bin}/llama-server-memt --help")
    assert_match "--memt", help_out
    assert_match "--memt-state-file", help_out
  end
end
