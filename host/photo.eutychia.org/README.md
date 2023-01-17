# photo.eutychia.org - pixelfed

## setup
```bash
$ cp .env.example .env 

$ vim .env

$ docker-compose run app php artisan key:generate

$ docker-compose run app php artisan storage:link

$ docker-compose run app php artisan migrate --force

$ docker-compose run app php artisan import:cities

$ docker-compose run app php artisan instance:actor

$ docker-compose run app php artisan route:cache

$ docker-compose run app php artisan view:cache

$ docker-compose run app php artisan config:cache

$ docker-compose up -d

$ docker-compose run app php artisan user:create

$ docker-compose run app php artisan route:cache

$ docker-compose run app php artisan view:cache

$ docker-compose run app php artisan config:cache

$ docker-compose run app php artisan passport:keys

```

see https://docs.pixelfed.org/running-pixelfed/installation.html#configure-environment-variables