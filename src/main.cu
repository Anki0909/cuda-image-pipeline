#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>

__global__ void print_threadIds()
{
    // threadIdx is a built-in variable that contains the thread index within the block
    printf("threadIdx.x = %d, threadIdx.y = %d, threadIdx.z = %d \n",
        threadIdx.x, threadIdx.y, threadIdx.z);
}

int main()
{
    int nx, ny;
    nx = 16; // number_of_elements_in_x = 16
    ny = 16; // number_of_elements_in_y = 16

    dim3 block(8, 8, 1); // thread_per_block (x, y, z), x <= 1024, y <= 1024, z <= 64, x * y * z <= 1024
    dim3 grid(nx / block.x, ny / block.y, 1);  // number_of_blocks (x, y, z), x <= 2147483647, y <= 65535, z <= 65535
    
    print_threadIds<<<grid, block>>>(); // kernal_name<<number_of_blocks, thread_per_block>>>(arguments for kernal);
    cudaDeviceSynchronize();

    cudaDeviceReset();
    return 0;
}