# Упаковка в Docker Compose

[![hexlet-check](https://github.com/Makso-87/devops-for-developers-project-74/actions/workflows/hexlet-check.yml/badge.svg)](https://github.com/Makso-87/devops-for-developers-project-74/actions) [![CI](https://github.com/Makso-87/devops-for-developers-project-74/actions/workflows/push.yml/badge.svg)](https://github.com/Makso-87/devops-for-developers-project-74/actions/workflows/push.yml)

Автоматизация развертывания и обновления локального окружения с помощью Docker Compose, Github Actions (CI), Makefile

Учебный проект Хекслета: https://ru.hexlet.io/programs/devops-for-developers
Как это должно работать: https://asciinema.org/a/zVrFYtslVReMsTyqEEetdWUY5

## Требования к системе

Необходима установленная программа Docker с Compose версии 2

## Установка

<!-- Опишите установку: клонирование, зависимости, переменные окружения -->

```bash
git clone https://github.com/Makso-87/devops-for-developers-project-74.git
cd devops-for-developers-project-74
```

## Docker Hub
#### Имя образа:
[makso87/devops-for-developers-project-74](https://hub.docker.com/r/makso87/devops-for-developers-project-74)

Узнать коммит, из которого был собран образ можно командой
```bash
docker buildx imagetools inspect \
  makso87/devops-for-developers-project-74:latest \
  --format '{{index .Image.Config.Labels "org.opencontainers.image.revision"}}'
```



## Команды

#### Сборка образа
```bash
make build
```
#### Запуск тестов
```bash
make test
```
#### Запуск тестов для Git Actions
```bash
make ci
```
#### Запуск проекта в режиме разработки
```bash
make dev
```

## Использование

<!-- Добавьте примеры запуска и запись asciinema — именно это смотрит работодатель -->

---

<details>
<summary>Автоматические тесты Хекслета</summary>

Тесты запускаются на каждый коммит. За запуск отвечает файл `.github/workflows/hexlet-check.yml` — не удаляйте и не переименовывайте ни его, ни репозиторий.

</details>

## О Хекслете

[Хекслет](https://ru.hexlet.io/) — школа программирования: авторские программы обучения с практикой, поддержкой наставников и реальными проектами, которые остаются в резюме. Этот репозиторий — один из таких проектов.
