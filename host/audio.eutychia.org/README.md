# audio.eutychia.org - funkwhale

## setup
```bash
$ cp .env.example .env 

$ openssl rand -base64 45 # for DJANGO_SECRET

$ vim .env 

$ docker-compose up -d postgres

$ docker-compose run --rm api python manage.py migrate

$ docker-compose run --rm api python manage.py createsuperuser

$ docker-compose up -d
```
