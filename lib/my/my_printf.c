/*
** EPITECH PROJECT, 2025
** test
** File description:
** test
*/

#include "my.h"
#include <stdarg.h>

static int handle_format(char spec, va_list args, const char *flags);
static void handle_percent_case(const char *format, int *i, va_list args);

int my_printf(const char *format, ...)
{
    va_list args;
    int i = 0;

    va_start(args, format);
    while (format[i]) {
        if (format[i] == '%')
            handle_percent_case(format, &i, args);
        else
            my_putchar(format[i]);
        i++;
    }
    va_end(args);
    return 0;
}
