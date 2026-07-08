# cuda-image-pipeline

A high performance, GPU-accelerated 2D image processing library implemented from scratch in modern C++ and CUDA. This project serves as a foundational exploration into mapping spatial data structures to GPU execution grids, avoiding memory bank conflicts, and maximizing memory throughput.

## Key Features
* **Shared Memory Tiling:** Optimized stencil operations (Gaussian and Sobel filters) by caching image patches into low-latency `__shared__` memory, drastically minimizing global memory transactions.
* **Coalesced Memory Access:** Enforced ideal memory alignment patterns across warps to maximize global memory bus utilization.
* **Atomic Parallel Reduction:** Implemented an image luminance and color histogram using `atomicAdd` to handle multi-threaded write contentions efficiently.
* **CPU vs. GPU Benchmarking:** Built-in performance tracking to measure exact execution times and speedup factors using standard C++ chrono and `cudaEvent_t`.
