/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_printf.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/01 17:38:59 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/03 15:28:43 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

static int	ft_check(const char f, va_list args, int len)
{
	if (f == 'd' || f == 'i')
		len += ft_putnbr(va_arg(args, int));
	if (f == 'u')
		len += ft_putnbr_unsigned(va_arg(args, unsigned int));
	if (f == 's')
		len += ft_putstr(va_arg(args, const char *));
	if (f == 'x')
		len += ft_hexadecimal(va_arg(args, unsigned int), "0123456789abcdef");
	if (f == 'X')
		len += ft_hexadecimal(va_arg(args, unsigned int), "0123456789ABCDEF");
	if (f == 'c')
		len += ft_putchar(va_arg(args, int));
	if (f == 'p')
		len += ft_ptr(va_arg(args, void *), "0123456789abcdef");
	if (f == '%')
		len += ft_putchar(37);
	return (len);
}

int	ft_printf(const char *f, ...)
{
	va_list	args;
	int		len;

	len = 0;
	va_start(args, f);
	if (!f)
		return (-1);
	while (*f)
	{
		if (*f == '%')
		{
			f++;
			len = ft_check(*f, args, len);
		}
		else
			len += ft_putchar(*f);
		f++;
	}
	va_end(args);
	return (len);
}
