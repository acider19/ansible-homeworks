# Домашнее задание к занятию 5 «Тестирование roles» - Муравский Артем

---
---

## Molecule

### Репозиторий

Роль: [acider19/vector-role](https://github.com/acider19/vector-role/tree/1.1.0)
Тег: 1.1.0

- Создан сценарий [default](https://github.com/acider19/vector-role/tree/1.1.0/molecule/default) с несколькими дистрибутивов (almalinux:10, ubuntu:22_04)
- В [verify.yml](https://github.com/acider19/vector-role/tree/1.1.0/molecule/default/verify.yml) добавлены assert'ы для проверки установки Vector
- Сценарий тестирования успешно проходит локально (окружение MacOS + OrbStack)

Скриншот успешно выполненого сценария (этап `converge`)

![molecule_default_success](img/converge.png)


Скриншот успешно выполненого сценария (этап `idempotence`)

![molecule_default_success](img/idempotence.png)


Скриншот успешно выполненого сценария (этап `verify`)

![molecule_default_success](img/verify.png)


Скриншот успешно выполненого сценария (заключительный этап)

![molecule_default_success](img/all.png)

---

## Tox

### Репозиторий

Роль: [acider19/vector-role](https://github.com/acider19/vector-role/tree/1.2.0)
Тег: 1.2.0

- Добавлен облегчённый сценарий [compatibility](https://github.com/acider19/vector-role/tree/1.2.0/molecule/compatibility) с драйвером `molecule_podman`
- Добавлен [tox.ini](https://github.com/acider19/vector-role/tree/1.2.0/tox.ini) с matrix py37-ansible210, py37-ansible30, py39-ansible210, py39-ansible30
- Закреплены версии зависимостей в [tox-requirements.txt](https://github.com/acider19/vector-role/tree/1.2.0/tox-requirements.txt)
- Тестовая матрица проходит успешно (`tox -r`)

Скриншот успешно выполненого сценария команды `tox` в контейнере `aragast/netology:latest` (см. примечание)

![molecule_compatibility_success](img/all2.png)


### Примечания
- Выполнено в контейнере `aragast/netology:latest` с `commands_pre` в [tox.ini](https://github.com/acider19/vector-role/tree/1.2.0/tox.ini) для исправления ошибки `[Podman runtime error](Error: OCI runtime error: crun: msg="flag provided but not defined: -cgroup-manager")`
