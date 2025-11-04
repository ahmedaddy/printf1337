/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.h                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/01 17:40:24 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/02 19:29:17 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef FT_PRINTF_H
# define FT_PRINTF_H
# include <stdarg.h>
# include <stdio.h>
# include <unistd.h>

int	ft_printf(const char *f, ...);
int	ft_putchar(char c);
int	ft_putnbr(int n);
int	ft_putstr(const char *s);
int	ft_putnbr_unsigned(unsigned int n);
int	ft_hexadecimal(unsigned int n, const char *hexa);
int	ft_ptr(void *n, const char *hexa);

#endif
