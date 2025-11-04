/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_ptr.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/02 18:58:12 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/02 19:26:34 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int	ft_ptr(void *n, const char *hexa)
{
	unsigned long		nb;
	int					i;
	char				str[32];
	int					len;

	len = 0;
	nb = (unsigned long)n;
	if (nb == 0)
		return (ft_putstr("(nil)"));
	i = 0;
	while (nb > 0)
	{
		str[i] = hexa[nb % 16];
		nb /= 16;
		i++;
	}
	len += ft_putstr("0x");
	--i;
	while (i >= 0)
	{
		len += ft_putchar(str[i]);
		i--;
	}
	return (len);
}
