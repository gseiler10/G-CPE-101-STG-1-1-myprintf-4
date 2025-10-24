/*
** EPITECH PROJECT, 2025
** tset
** File description:
** test
*/

#include "my.h"
#include <stdio.h>
#include <unistd.h>

void my_put_float(double f, int precision)
{
    int i;
    double temp_f;

    i = (int)f;
    temp_f = f - i;
    my_put_nbr(i);
    my_putchar('.');
    if (temp_f < 0)
        temp_f *= -1;
    while (precision > 0) {
        temp_f *= 10;
        i = (int)temp_f;
        my_put_nbr(i);
        temp_f -= i;
        precision--;
    }
}
