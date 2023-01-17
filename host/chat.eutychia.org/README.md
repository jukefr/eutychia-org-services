# chat.eutychia.org - synapse + element

## setup

```bash
$ cp .env.example .env

$ vim .env

$ cp element-config.example.json element-config.json

$ vim element-config.json # replace example domain name with the one you want and set brand name

$ docker run -it --rm  -v "$PWD/data/synapse:/data" -e SYNAPSE_SERVER_NAME=chat.example.org -e SYNAPSE_REPORT_STATS=yes matrixdotorg/synapse:latest generate

$ sudo vim data/synapse/homeserver.yaml # and disable sqlite database and enable postgres one, delete password line

# see https://github.com/matrix-org/synapse/blob/master/docs/delegate.md#serving-a-well-knownmatrixserver-file-with-synapse=

$ docker-compose up -d

$ docker-compose exec synapse register_new_matrix_user -c /data/homeserver.yaml http://localhost:8008
```

## notes

```yaml
database:
  name: psycopg2
  txn_limit: 10000
  args:
    user: postgres
    database: postgres
    host: postgres
    port: 5432
    cp_min: 5
    cp_max: 10
```

permissions might be weird on `data/synapse/media_store`, in this case run

```bash
$ sudo chown -R 991:991 ./data/synapse/media_store
```

https://federationtester.matrix.org to test
