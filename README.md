# Домашнее задание к занятию 3 «Использование Ansible» - Муравский Артем

Описание плейбука: [playbook/site.yaml](playbook/site.yaml)

Плейбук разворачивает конфигурации на учебном стенде из трех хостов:

- `clickhouse` — установка ClickHouse и создание БД;
- `vector` — установка и настройка Vector;
- `lighthouse` — установка nginx и публикация LightHouse.

Для локальной проверки вместо Yandex Cloud на MacOS используется OrbStack. Inventory лежит здесь:

```bash
playbook/inventory/prod.yaml
```

## Что делает playbook

Плей №0 проверяет доступность всех хостов через `ping`.

Плей №1.1 `Install nginx`:

- устанавливает nginx;
- кладет основной конфиг nginx из шаблона `nginx.conf.j2`;
- запускает или перезагружает nginx через handlers.

Плей №1.2 `Install and configure LightHouse`:

- устанавливает `git`;
- клонирует репозиторий LightHouse;
- создает nginx-конфиг для открытия LightHouse;
- после изменения конфига перезагружает nginx.

Плей №2 `Install Clickhouse`:

- устанавливает зависимости для apt;
- добавляет GPG-ключ и репозиторий ClickHouse;
- ставит пакеты ClickHouse;
- запускает сервис ClickHouse;
- создает базу данных.

Плей №3 `Install and configure Vector`:

- создает директории для Vector;
- скачивает и распаковывает архив Vector;
- создает системного пользователя и группу;
- кладет конфиг Vector из шаблона;
- устанавливает systemd unit;
- создает symlink на бинарник;
- запускает и включает сервис Vector.

## Основные параметры

Общие переменные:

```yaml
nginx_user: www-data
```

LightHouse:

```yaml
lighthouse_repo: https://github.com/VKCOM/lighthouse.git
lighthouse_branch: master
lighthouse_dir: /opt/lighthouse
lighthouse_port: 80
lighthouse_server_name: _
```

ClickHouse:

```yaml
clickhouse_database: logs
clickhouse_packages:
  - clickhouse-client
  - clickhouse-server
  - clickhouse-common-static
```

Vector:

```yaml
vector_version: 0.55.0
vector_arch: aarch64-unknown-linux-musl
vector_install_dir: /opt/vector
vector_config_dir: /etc/vector
vector_data_dir: /var/lib/vector
vector_user: vector
vector_group: vector
vector_http_port: 8080
```

Переменные лежат в:

```bash
playbook/group_vars/
```

## Теги

Для обеспечения удобства управления плейбуком используются теги:

- `nginx` — установка и настройка nginx;
- `lighthouse` — установка и настройка LightHouse;
- `clickhouse` — установка ClickHouse и создание БД;
- `vector` — установка и настройка Vector.

Примеры запуска:

```bash
ansible-playbook playbook/site.yaml --tags nginx
ansible-playbook playbook/site.yaml --tags lighthouse
ansible-playbook playbook/site.yaml --tags clickhouse
ansible-playbook playbook/site.yaml --tags vector
```

Можно запустить несколько тегов:

```bash
ansible-playbook playbook/site.yaml --tags nginx,lighthouse
```

Или пропустить часть плейбука:

```bash
ansible-playbook playbook/site.yaml --skip-tags clickhouse
```

## Проверки

Проверка доступности хостов:

```bash
ansible all -m ping
```

Проверка синтаксиса:

```bash
ansible-playbook --syntax-check playbook/site.yaml
```

Проверка через `ansible-lint`:

```bash
ansible-lint playbook/site.yaml
```

Пробный запуск без внесения изменений:

```bash
ansible-playbook playbook/site.yaml --check
```

Запуск с выводом изменений:

```bash
ansible-playbook playbook/site.yaml --diff
```

Повторный запуск с `--diff` нужен для проверки идемпотентности. В норме второй запуск не должен вносить изменений.

## Как проверить после запуска

LightHouse:

```bash
curl http://localhost
```

ClickHouse:

```bash
curl http://localhost:8123/ping
```

Vector:

```bash
ansible vector -m shell -a "systemctl is-active vector && vector --version"
```

## Примечание по OrbStack

В inventory хосты описаны через `ansible_host: orb`, потому что стенд запущен локально в OrbStack.

Фактически подключения идут так:

```bash
ssh ubuntu-ch@orb
ssh ubuntu-vector@orb
ssh ubuntu-lh@orb
```

В Yandex Cloud вместо `orb` нужно будет указать реальные IP-адреса виртуальных машин.
