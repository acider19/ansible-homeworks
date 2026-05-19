# Домашнее задание к занятию 1 «Введение в Ansible» - Муравский Артем

1. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/test.yaml`

![test env](img/screen1_1.png)

2. Меняем значение переменной в [playbook/group_vars/all/examp.yaml](playbook/group_vars/all/examp.yaml). Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/test.yaml`

![test env2](img/screen2_1.png)

3. Создаем окружение в docker, выполняем
```
docker run -d --name fedora balenalib/aarch64-fedora-python:latest tail -f /dev/null
docker run -d --name ubuntu python:3.11-slim tail -f /dev/null
```

4. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml`

![prod env](img/screen4_1.png)

5. Меняем значения переменных в [playbook/group_vars/deb/examp.yaml](playbook/group_vars/deb/examp.yaml) на `deb default fact` и в [playbook/group_vars/el/examp.yaml](playbook/group_vars/el/examp.yaml) на `el default fact`

6. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml`

![prod env2](img/screen6_1.png)

7. Выполняем команды `ansible-vault encrypt playbook/group_vars/deb/examp.yaml` и `ansible-vault encrypt playbook/group_vars/el/examp.yaml` вводим пароль `netology` после каждой

8. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml --ask-vault-pass`, вводим пароль `netology`, скриншот соответствует из п. 6

9. Выполняем команду `ansible-doc -t connection -l` и выбираем плагин `ansible.builtin.local`

10. В [playbook/inventory/prod.yaml](playbook/inventory/prod.yaml) добавляем группу `local` и хост `localhost`

```yaml
local:
  hosts:
    localhost:
      ansible_connection: local
```

11. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml --ask-vault-pass`, вводим пароль `netology`

![prod env3](img/screen11_1.png)

## Необязательные задания

1. Выполняем команды `ansible-vault decrypt playbook/group_vars/deb/examp.yaml` и `ansible-vault decrypt playbook/group_vars/el/examp.yaml` вводим пароль `netology` после каждой

2. Выполняем команду `ansible-vault encrypt_string`, вводим пароль `netology`, вводим `PaSSw0rd`, вводим два раза подряд `Ctrl+D`, получаем зашифрованную строку вида
```yaml
!vault |
          $ANSIBLE_VAULT;1.1;AES256
          34306264346130313437353631383962613439613562653034323130393263363839646366646230
          6263666332333331323565343137636134623431383139630a343932626263663233313261303630
          64656262623566613039636230633830363137343430633932353036613732316634646636663632
          6466616433346231620a303462393566383632333732666366353063313764353532383635313037
          6630  
```
Вставляем полученную строку в соответствующую переменную в [playbook/group_vars/all/examp.yaml](playbook/group_vars/all/examp.yaml)

3. Выполняем команду `ansible-playbook playbook/site.yaml -i playbook/inventory/prod.yaml --ask-vault-pass`

![encr var](img/screen_neobyaz3_1.png)

5. [Скрипт](script.sh)
