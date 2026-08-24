#ifndef COMMON_H
#define COMMON_H

#include <stdio.h>
#include <cstring>
#include <time.h>
#include <stdlib.h>
#include <fstream>

#include "cuda_runtime.h"
#include "device_launch_parameters.h"

void compare_arrays(int * a, int * b, int size);

void query_device();

#endif