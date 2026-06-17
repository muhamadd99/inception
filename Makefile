NAME = inception
COMPOSE_FILE = ./srcs/docker-compose.yml
DATA_FILES = /home/mbani-ya/data

all: setup build

setup: 
	@sudo mkdir -p /home/mbani-ya/data/mariadb
	@sudo mkdir -p /home/mbani-ya/data/wordpress
	@sudo chmod 777 /home/mbani-ya
	@sudo chmod -R 777 /home/mbani-ya/data

build: setup
	@sudo docker compose -f $(COMPOSE_FILE) up -d --build

up: setup
	@sudo docker compose -f $(COMPOSE_FILE) up -d

clean:
	@sudo docker compose -f $(COMPOSE_FILE) down -v

fclean: clean
	@sudo rm -rf $(DATA_FILES)
	@sudo docker system prune -af

re: fclean all

.PHONY: all setup build up clean fclean re