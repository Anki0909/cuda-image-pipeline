#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>

__global__ void print_details()
{
    // Print the block indices, block dimensions, and grid dimensions for the current thread
    printf("blockIdx.x = %d, blockIdx.y = %d, blockIdx.z = %d, blockDim.x = %d, blockDim.y = %d, blockDim.z = %d, gridDim.x = %d, gridDim.y = %d, gridDim.z = %d\n",
        blockIdx.x, blockIdx.y, blockIdx.z,
        blockDim.x, blockDim.y, blockDim.z,
        gridDim.x, gridDim.y, gridDim.z);
}

int main()
{
    int nx, ny, nz;
    nx = 4; // number_of_elements_in_x = 4
    ny = 4; // number_of_elements_in_y = 4
    nz = 4; // number_of_elements_in_z = 4

    dim3 block(2, 2, 2); // thread_per_block (x, y, z), x <= 1024, y <= 1024, z <= 64, x * y * z <= 1024
    dim3 grid(nx / block.x, ny / block.y, nz / block.z);  // number_of_blocks (x, y, z), x <= 2147483647, y <= 65535, z <= 65535
    
    print_details<<<grid, block>>>(); // kernal_name<<number_of_blocks, thread_per_block>>>(arguments for kernal);
    cudaDeviceSynchronize();

    cudaDeviceReset();
    return 0;
}