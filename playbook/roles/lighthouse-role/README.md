lighthouse-role
=========

Ansible role for installing and configuring Lighthouse.

Role Variables
--------------

|var|default value|description|
|---|---|---|
|lighthouse_port|80|Port to listen on|
|lighthouse_server_name|_|Server name|
|lighthouse_repo|https://github.com/VKCOM/lighthouse.git|Repository to install from|  
|lighthouse_branch|master|Branch to install from|
|lighthouse_dir|/opt/lighthouse|Installation directory|
|nginx_user|www-data|Nginx user|

Example Playbook
----------------

    - hosts: servers
      roles:
         - { role: lighthouse-role, lighthouse_port: 80 }

License
-------

MIT

Author Information
------------------

Artyom Muravskiy
Student of DevOps from zero course by Netology. FOPS-41.
