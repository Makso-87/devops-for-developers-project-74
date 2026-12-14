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