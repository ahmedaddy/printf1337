/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_putnbr.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/01 17:39:55 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/02 19:28:36 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int	ft_putnbr(int n)
{
	int		len;
	char	str[11];
	int		i;
	char	r;

	i = 0;
	len = 0;
	if (n == -2147483648)
		return (ft_putstr("-2147483648"));
	if (n == 0)
		return (ft_putchar('0'));
	if (n < 0)
	{
		n *= -1;
		len += ft_putchar('-');
	}
	while (n > 0)
	{
		r = (n % 10) + '0';
		str[i++] = r;
		n /= 10;
	}
	while (i > 0)
		len += ft_putchar(str[--i]);
	return (len);
}
