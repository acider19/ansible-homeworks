# Домашнее задание к занятию 4 «Работа с roles» - Муравский Артем

Плейбук: [playbook/site.yaml](playbook/site.yaml)


## Роли

Роли подключаются через [requirements.yaml](requirements.yaml):

- `clickhouse` — внешняя роль `AlexeySetevoi/ansible-clickhouse`;
- `vector-role` — собственная роль для Vector, исходник расположен в [GitHub репозитории](https://github.com/acider19/vector-role);
- `lighthouse-role` — собственная роль для nginx и LightHouse, исходник расположен в [GitHub репозитории](https://github.com/acider19/lighthouse-role).

Установка ролей:

```bash
ansible-galaxy install -r requirements.yaml -p playbook/roles
```

## Что делает playbook

- проверяет доступность всех хостов;
- применяет роль `clickhouse` на группе `clickhouse`;
- применяет роль `vector-role` на группе `vector`;
- применяет роль `lighthouse-role` на группе `lighthouse`.
