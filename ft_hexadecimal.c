/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_hexadecimal.c                                   :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aaddy <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/02 15:11:11 by aaddy             #+#    #+#             */
/*   Updated: 2025/11/02 18:11:27 by aaddy            ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "ft_printf.h"

int	ft_hexadecimal(unsigned int n, const char *hexa)
{
	int		i;
	char	str[32];
	int		len;

	if (n == 0)
		return (ft_putchar('0'));
	i = 0;
	while (n > 0)
	{
		str[i] = hexa[n % 16];
		n /= 16;
		i++;
	}
	len = 0;
	str[i] = '\0';
	--i;
	while (i >= 0)
	{
		len += ft_putchar(str[i]);
		i--;
	}
	return (len);
}
