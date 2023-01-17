# video.eutychia.org - peertube

## setup

```bash
$ cp .env.example .env

$ vim .env

$ docker-compose up -d

$ docker-compose logs | grep User # to get root generated account

# docker image used includes a server app for the livechat plugin

# add this to root crontab to clean logs (you shouldnt need to since folders are mounted as root and containers run as mastodon)
# */5 * * * * rm -rf /home/k/services/video.eutychia.org/data/peertube/data/logs/*.log
```
