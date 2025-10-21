##
## EPITECH PROJECT, 2025
## test
## File description:
## test
##

NAME    =    libmy.a

SRC    =    lib/my/my_printf.c                \
	lib/my/handle_format.c           \
        lib/my/print_int.c                \
        lib/my/print_str_char.c            \
        lib/my/print_base.c                  \
        lib/my/print_pointer.c                \
        lib/my/print_float.c                   \
        lib/my/utils_flags.c            \
        lib/my/my_put_unsigned.c        \
        lib/my/my_putnbr_base.c            \
        lib/my/my_put_float.c            \
        lib/my/my_putchar.c                \
        lib/my/my_putstr.c                \
        lib/my/my_put_nbr.c                \
        lib/my/my_strlen.c

OBJ    =    $(SRC:.c=.o)

CFLAGS    =    -W -Wall -Wextra -Iinclude 

all: $(NAME)

$(NAME): $(OBJ)
	ar rc $(NAME) $(OBJ)

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
