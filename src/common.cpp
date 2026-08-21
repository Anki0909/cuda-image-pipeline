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