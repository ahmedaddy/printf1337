LIBC = ar rcs
CFLAGS = -Wall -Werror -Wextra
CC = cc
NAME = libftprintf.a
RM = rm -f
SRC = ft_printf.c ft_putstr.c ft_putnbr.c ft_putchar.c ft_putnbr_unsigned.c ft_hexadecimal.c ft_ptr.c
OBJ = $(SRC:.c=.o)

all : $(NAME)

$(NAME) : $(OBJ)
	$(LIBC) $(NAME) $(OBJ)

clean :
	${RM} $(OBJ) ${NAME}
fclean : clean
	${RM} ${NAME}
re : fclean ${NAME}

.PHONY: all clean fclean re
