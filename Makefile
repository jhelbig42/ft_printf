# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: jhelbig <jhelbig@student.42berlin.de>      +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/11/07 14:46:57 by jhelbig           #+#    #+#              #
#    Updated: 2024/11/28 12:40:31 by jhelbig          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a

SRC = ft_print_char.c \
	ft_printf.c \
	ft_print_number_base.c \
	ft_print_pointer.c \
	ft_print_str.c

SRCS_DIR = srcs/
OBJS_DIR = objs/

SRCS = $(addprefix $(SRCS_DIR), $(SRC))

OBJS = $(SRCS:$(SRCS_DIR)%.c=$(OBJS_DIR)%.o)

HEADERS = srcs/ft_printf.h

CC = cc

CFLAGS = -Wall -Werror -Wextra

all: $(NAME)

${NAME}: ${OBJS} ${HEADERS}
	ar rcs $(NAME) $(OBJS)

#$< is the first depency, $@ is the target
$(OBJS_DIR)%.o: $(SRCS_DIR)%.c $(HEADERS)
	mkdir -p $(OBJS_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

clean: 
	rm -f $(OBJS_DIR)/*.o
	rm -rf $(OBJS_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re test bonus
