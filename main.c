#include "include/my.h"

int main(void)
{
    int n = 42;
    int neg = -42;
    unsigned int u = 4294967295;
    char c = 'A';
    char *s = "Hello";
    void *p = s;

    my_printf("==== BASIC TYPES ====\n");
    my_printf("Char: %c\n", c);
    my_printf("String: %s\n", s);
    my_printf("Int: %d | %i\n", n, neg);
    my_printf("Unsigned: %u\n", u);
    my_printf("Octal: %o\n", n);
    my_printf("Hex lower: %x\n", n);
    my_printf("Hex upper: %X\n", n);
    my_printf("Pointer: %p\n", p);
    my_printf("Percent: %%\n\n");

    my_printf("==== FLAGS ====\n");
    my_printf("Plus flag (+): %+d %+i %+u\n", n, neg, u);
    my_printf("Space flag ( ): % d % i % u\n", n, neg, u);
    my_printf("Sharp flag (#): %#o %#x %#X\n", n, n, n);
    my_printf("Zero flag (0): %010d %010i %010u %010x\n", n, neg, u, n);
    my_printf("Minus flag (-): %-10d|%-10i|%-10u|%-10x|\n", n, neg, u, n);
    return 0;
}
