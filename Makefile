setup:
	cp -n .env.example .env || true
	docker compose run --rm app make setup

dev:
	docker compose up -d

test: ci

ci:
	docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	status=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$status