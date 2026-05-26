# Домашнее задание к занятию 6 «Создание собственных модулей» — Муравский Артем

## Описание

Выполнено домашнее задание «Создание собственных модулей».
Реализован модуль `my_own_module`, создающий текстовый файл на хосте
по параметрам `path` и `content`. На его основе создана коллекция
`my_own_collection.my_own_module`, включающая роль `my_own_role`
с параметрами по умолчанию.

## Состав коллекции

- **Модуль** `my_own_module` — создаёт файл по пути `path` с содержимым `content`
- **Роль** `my_own_role` — обёртка над модулем с default-параметрами
  - `my_own_role_path: /tmp/default_ansible_file.txt`
  - `my_own_role_content: "Default content from my_own_role"`

## Ссылки

- [Репозиторий коллекции](https://github.com/acider19/my_own_collection)
- [Релиз 1.0.0](https://github.com/acider19/my_own_collection/releases/tag/1.0.0)
- [Архив .tar.gz](https://github.com/acider19/my_own_collection/releases/download/1.0.0/my_own_collection-my_own_module-1.0.0.tar.gz)

## Скриншоты

**Шаг 4** — проверка модуля на исполняемость локально

![step_4](img/step_4.png)

**Шаг 6** — проверка идемпотентности

![step_6](img/step_6.png)

**Шаг 15** — установка коллекции из локального архива

![step_15](img/step_15.png)

**Шаг 16** — запуск playbook через установленную коллекцию

![step_16](img/step_16.png)
