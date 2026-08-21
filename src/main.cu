#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>

__global__ void unique_idx_calc_threadIdx(int * index)
{
    int tid = threadIdx.x;
    printf("threadIdx: %d, value: %d \n", tid, index[tid]);
}

__global__ void global_idx_calculation_2d(int * index)
{
    int tid = blockDim.x * threadIdx.y + threadIdx.x;
    int num_threads_per_block = blockDim.x * blockDim.y;
    int block_offset = blockIdx.x * num_threads_per_block;
    int num_threads_per_row = num_threads_per_block * gridDim.x;
    int row_offset = num_threads_per_row * blockIdx.y;
    int gid = row_offset + block_offset + tid;
    printf("blockIdx.x: %d, blockIdx.y: %d, threadIdx.x: %d, threadIdx.y: %d, gid: %d, value: %d \n",
        blockIdx.x, blockIdx.y, threadIdx.x, threadIdx.y, gid, index[gid]);
}

int main()
{
    int array_size = 16;
    int array_byte_size = sizeof(int) * array_size;
    int h_data[] = {23,9,4,53,65,12,1,33,87,45,23,12,342,56,44,99};

    for (int i = 0; i < array_size; i++)
    {
        printf("%d ", h_data[i]);
    }
    printf("\n\n");
    
    int * d_data;
    cudaMalloc((void**)&d_data, array_byte_size);
    cudaMemcpy(d_data, h_data, array_byte_size, cudaMemcpyHostToDevice);

    dim3 block(2,2);
    dim3 grid(2,2);
    global_idx_calculation_2d<<<grid, block>>>(d_data);
    cudaDeviceSynchronize();

    cudaDeviceReset();
    return 0;
}