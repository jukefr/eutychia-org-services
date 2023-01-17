# social.eutychia.org - mastodon

## setup
```bash
$ cp .env.example .env 

$ vim .env

$ docker-compose run --rm web bundle exec rake mastodon:setup # and copy the output of the secrets into .env and respond yes when it asks to prepare database

$ sudo chown -R 991:991 data/mastodon

$ docker-compose up -d

# add this to root crontab to clean logs (you shouldnt need to since folders are mounted as root and containers run as mastodon)
# */5 * * * * rm -rf /home/k/services/social.eutychia.org/data/mastodon_logs*/**/*.log

```

## notes
**postgres host is postgres not db**
```
PostgreSQL host: postgres
PostgreSQL port: 5432
Name of PostgreSQL database: postgres
Name of PostgreSQL user: postgres
Password of PostgreSQL user: 
Database configuration works! 🎆
```

permissions might be weird
```
$ sudo chown -R 991:991 data/mastodon
```