# cloud.eutychia.org - nextcloud

## setup
```bash
$ cp .env.example .env 

$ vim .env

$ docker-compose up -d

$ sudo vim data/nextcloud/config/config.php
# add
#   'trusted_proxies'   => ['10.0.0.1'],
#   'overwriteprotocol' => 'https',

$ crontab -e
# add
#   */5 * * * * docker exec -u www-data cloudeutychiaorg_web_1 php cron.php

```


## notes
make sure you select postgres and fill in details on setup page


## todo
see why cron wouldnt work inside docker