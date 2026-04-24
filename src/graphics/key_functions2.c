/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   key_functions2.c                                   :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: jstrojsa <jstrojsa@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/11/02 15:48:17 by jstrojsa          #+#    #+#             */
/*   Updated: 2024/11/02 15:55:57 by jstrojsa         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "cub3d.h"
#include "stdio.h"

void	key_left(t_data *game)
{
	game->player_angle += ANGLE_ROTATION;
	if (game->player_angle >= 2 * M_PI)
		game->player_angle = 0;
	game->keys[XK_Left] = false;
}

void	key_right(t_data *game)
{
	game->player_angle -= ANGLE_ROTATION;
	if (game->player_angle < 0)
		game->player_angle = (2 * M_PI) - ANGLE_ROTATION;
	game->keys[XK_Right] = false;
}
