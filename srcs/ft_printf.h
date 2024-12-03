/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.h                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: jhelbig <jhelbig@student.42berlin.de>      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/11/28 11:42:41 by jhelbig           #+#    #+#             */
/*   Updated: 2024/11/28 13:19:57 by jhelbig          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef FT_PRINTF_H
# define FT_PRINTF_H

# include <stdarg.h>
# include <stdio.h>
# include <stdlib.h>
# include <unistd.h>

int	print_pointer(void *pointer);
int	print_number_base(long long nbr, char *base, int base_len);
int	print_char(int c);
int	print_str(char *str);
int	ft_printf(const char *format, ...);
int	print_ull_base(unsigned long long nbr, char *base, int base_len);

#endif
