##
## EPITECH PROJECT, 2025
## test
## File description:
## test
##

NAME = my_printf
LIBNAME = libmy.a

SRC = main.c

LIBSRC =	lib/my/handle_format.c   \
	lib/my/print_int.c                \
      lib/my/print_str_char.c              \
      lib/my/print_base.c                   \
      lib/my/print_pointer.c                 \
      lib/my/print_float.c                    \
      lib/my/utils_flags.c                     \
      lib/my/my_put_unsigned.c                  \
      lib/my/my_putnbr_base.c                    \
      lib/my/my_put_float.c            \
      lib/my/my_putchar.c                \
      lib/my/my_putstr.c                \
      lib/my/my_put_nbr.c                \
      lib/my/my_strlen.c            \
      my_printf.c

OBJ = $(SRC:.c=.o)
LIBOBJ = $(LIBSRC:.c=.o)

CFLAGS = -Wall -Wextra -Iinclude

all: $(LIBNAME) 

$(LIBNAME): $(LIBOBJ)
	ar rc $(LIBNAME) $(LIBOBJ)
	ranlib $(LIBNAME)

test: $(OBJ) $(LIBNAME)
	epiclang  $(OBJ) -L. -lmy $(CFLAGS)

clean:
	rm -f $(OBJ)
	rm -f $(LIBOBJ)

fclean: clean
	rm -f $(LIBNAME)

re: fclean all

.PHONY: all clean fclean re test
