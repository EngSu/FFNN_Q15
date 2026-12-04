#include "pe_array.h"

void pe_array_reset(
    PeArray *array)
{

    for (int i = 0; i < NUM_PE; i++)
    {
        pe_reset(&array->pe[i]);
    }
}

void pe_array_load(
    PeArray *array,
    int pe_index,
    nn_data_t input,
    nn_data_t weight)
{

    if (pe_index < NUM_PE)
    {

        pe_load_input(
            &array->pe[pe_index],
            input);

        pe_load_weight(
            &array->pe[pe_index],
            weight);
    }
}

void pe_array_tick(
    PeArray *array)
{

    for (int i = 0; i < NUM_PE; i++)
    {

        array->pe[i].enable = true;

        pe_tick(
            &array->pe[i]);
    }
}

nn_data_t pe_array_get_output(
    PeArray *array,
    int pe_index)
{

    return pe_get_output(
        &array->pe[pe_index]);
}