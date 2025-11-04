/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_putnbr_unsigned.c                               :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/01 17:38:38 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/01 17:38:40 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int	ft_putnbr_unsigned(unsigned int n)
{
	int		len;
	char	str[11];
	int		i;
	char	r;

	i = 0;
	len = 0;
	if (n == 0)
		return (ft_putchar('0'));
	while (n > 0)
	{
		r = (n % 10) + '0';
		str[i] = r;
		n /= 10;
		i++;
	}
	str[i] = '\0';
	while (i > 0)
	{
		len += ft_putchar(str[--i]);
	}
	return (len);
}
