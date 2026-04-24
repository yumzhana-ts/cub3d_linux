# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: jstrojsa <jstrojsa@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2023/12/10 22:36:40 by jstrojsa          #+#    #+#              #
#    Updated: 2024/11/02 15:49:28 by jstrojsa         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME := cub3d

CC := gcc

CFLAGS := -Wall -Wextra -Werror -Iheaders/

SOURCE := src/cub3d.c
LIBRARY := -lmlx -lXext -lX11 -L./minilibx -lm
PRINTF_LIB := ft_printf/libftprintf.a
MINILIBX := minilibx/
LIBFT_DIR	:= libft/

GETNEXTLINE := get_next_line/get_next_line_utils.c \
				get_next_line/get_next_line.c

GRAPH_FILES := src/graphics/camera_helper.c \
                  src/graphics/camera_init.c \
                  src/graphics/draw_borders.c \
                  src/graphics/draw_map.c \
                  src/graphics/draw_player.c \
                  src/graphics/graphics_processing.c \
                  src/graphics/key_functions.c \
                  src/graphics/key_functions2.c \
                  src/graphics/mlx_init_create_win.c \
                  src/graphics/movement.c \
                  src/graphics/reset_color.c \
                  src/graphics/scaling_img_put_pixel.c \
                  src/graphics/texture.c \
                  src/graphics/texture_file.c \
                  src/graphics/texture_helper.c

MAP_FILES := src/map/color_helper.c \
             src/map/color_parsing.c \
             src/map/map_handler.c \
             src/map/map_helpers.c \
             src/map/map_manipulation.c \
             src/map/map_parsing.c \
             src/map/map_verification.c \
             src/map/player_verification.c \
             src/map/read_file.c \
             src/map/texture_parsing.c

UTIL_FILES := src/utils/util_1.c \
               src/utils/util_2.c \
               src/utils/util_3.c \
               src/utils/util_4.c \
               src/utils/util_5.c

DDA_FILES := src/dda/dda.c \
             src/dda/fov.c \
             src/dda/helper.c \
             src/dda/helper_count.c \
             src/dda/intersections.c \
             src/dda/update_dda.c \
             src/dda/zero_infinity.c

SRCS 		:= $(SOURCE) $(GRAPH_FILES) $(MAP_FILES) $(UTIL_FILES) $(DDA_FILES) $(GETNEXTLINE) 

all:
	make -C $(MINILIBX)
	make -C ft_printf
	make -C $(LIBFT_DIR)
	$(CC) $(CFLAGS) $(SRCS) $(LIBFT_DIR)/libft.a $(PRINTF_LIB) $(LIBRARY) -o $(NAME)

clean:
	make fclean -C ft_printf
	make clean -C $(MINILIBX)

fclean:
	make clean -C $(MINILIBX)
	make fclean -C ft_printf
	rm -rf $(NAME)
	make fclean -C $(LIBFT_DIR)
	# rm -rf $(NAME_BONUS)
	@echo "Executable removed."

re: fclean all

.PHONY: all bonus clean fclean run run_bonus re
