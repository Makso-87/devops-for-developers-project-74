test:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

build:
	docker compose -f docker-compose.yml build app

dev:
	docker compose up

ci:
	make test