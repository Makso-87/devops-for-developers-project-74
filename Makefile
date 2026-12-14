test:
	docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

build:
	docker compose -f docker-compose.yml build app

dev:
	docker compose up

ci:
	@tests_exit_code=0; \
	docker compose -p blog-test -f docker-compose.yml up --build --abort-on-container-exit --exit-code-from app \
		|| tests_exit_code=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$tests_exit_code

get-commit:
	docker buildx imagetools inspect \
	makso87/devops-for-developers-project-74:latest \
	--format '{{index .Image.Config.Labels "org.opencontainers.image.revision"}}{{"\n"}}'

env:
	@if [ ! -f .env ]; then \
		cp ./.env.example ./.env; \
		echo "Файл .env успешно создан."; \
	else \
		echo "Файл .env уже существует."; \
	fi