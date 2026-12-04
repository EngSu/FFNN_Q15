#ifndef PE_ARRAY_H
#define PE_ARRAY_H

#include "common.h"
#include "pe.h"

#define NUM_PE 2

typedef struct
{

    ProcessingElement pe[NUM_PE];

} PeArray;

/*
 * Initialize PE array
 */

void pe_array_reset(
    PeArray *array);

/*
 * Load one input and weight into PE
 */

void pe_array_load(
    PeArray *array,
    int pe_index,
    nn_data_t input,
    nn_data_t weight);

/*
 * Execute one clock cycle
 */

void pe_array_tick(
    PeArray *array);

/*
 * Read PE result
 */

nn_data_t pe_array_get_output(
    PeArray *array,
    int pe_index);

#endif