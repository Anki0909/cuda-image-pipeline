#include "common.h"

// compare arrays
void compare_arrays(int * a, int * b, int size)
{
    for (int i = 0; i < size; i++)
    {
        if (a[i] != b[i])
        {
            printf("Arrays are different \n");
            printf("%d - %d | %d \n", i, a[i], b[i]);
        }
    }
    printf("Comparison ended! \n");
}

// print GPU device properties

void query_device()
{
    int deviceCount = 0;
    cudaGetDeviceCount(&deviceCount);

    if (deviceCount == 0)
    {
        printf("No CUDA supported devices found.\n");
        return;
    }

    for (int i = 0; i < deviceCount; ++i)
    {
        cudaDeviceProp deviceProp;
        cudaGetDeviceProperties(&deviceProp, i);

        printf("Device %d: %s\n", i, deviceProp.name);
        printf("  Number of multiprocessors: \t\t\t\t%d\n", deviceProp.multiProcessorCount);
        printf("  Clock Rate: \t\t\t\t\t\t%.2f GHz\n", deviceProp.clockRate / 1e6);
        printf("  Compute Capability: \t\t\t\t\t%d.%d\n", deviceProp.major, deviceProp.minor);
        printf("  Total amount of global memory in GB: \t\t\t%.2f GB\n", (float)deviceProp.totalGlobalMem / (1024 * 1024 * 1024));
        printf("  Total amount of constant memory in KB: \t\t%.2f KB\n", (float)deviceProp.totalConstMem / 1024);
        printf("  Total amount of shared memory per block in KB: \t%.2f KB\n", (float)deviceProp.sharedMemPerBlock / 1024);
        printf("  Total number of shared memory per MP in KB: \t\t%.2f KB\n", (float)(deviceProp.sharedMemPerBlock * deviceProp.multiProcessorCount) / 1024);
        printf("  Total number of registers per block:\t\t\t%d\n", deviceProp.regsPerBlock);
        printf("  Warp size:\t\t\t\t\t\t%d\n", deviceProp.warpSize);
        printf("  Maximum number of threads per block: \t\t\t%d\n", deviceProp.maxThreadsPerBlock);
        printf("  Maximum number of threads per multiprocessor: \t%d\n", deviceProp.maxThreadsPerMultiProcessor);
        printf("  Maximum number of wraps per multiprocessor: \t\t%d\n", deviceProp.maxThreadsPerMultiProcessor / deviceProp.warpSize);
        printf("  Maximum size of each dimension of a block: \t\t%d x %d x %d\n", deviceProp.maxThreadsDim[0], deviceProp.maxThreadsDim[1], deviceProp.maxThreadsDim[2]);
        printf("  Maximum size of each dimension of a grid: \t\t%d x %d x %d\n", deviceProp.maxGridSize[0], deviceProp.maxGridSize[1], deviceProp.maxGridSize[2]);
    }
}