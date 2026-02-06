include .env
export $(shell sed 's/=.*//' .env)

.PHONY: build
build:
	docker compose build --no-cache

.PHONY: up
up:
	docker compose up

.PHONY: upd
upd:
	docker compose up -d

.PHONY: down
down:
	docker compose down

.PHONY: backend
backend:
	docker exec -it django-only bash

.PHONY: db
db:
	docker exec -it django-only-mysql bash -c "mysql -u $${MYSQL_USER} -p$${MYSQL_PASSWORD}"

.PHONY: freeze
freeze:
	pip freeze > requirements.txt

.PHONY: schema
schema:
	python manage.py spectacular --file ../openapi/schema.yaml

.PHONY: makemigrations
makemigrations:
	python manage.py makemigrations

.PHONY: migrate
migrate:
	python manage.py migrate

.PHONY:deploy
deploy:
	gunicorn config.wsgi:application --bind 0.0.0.0:8000