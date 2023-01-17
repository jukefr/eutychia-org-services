# code.eutychia.org - gitlab

## setup

```bash
$ cp .env.example .env # and edit values

$ docker-compose up -d

$ docker-compose logs web | grep root # to get the default root logins

$ docker-compose exec -T gitlab-runner gitlab-runner register # hostname is http://web

# added this to my root crontab cuz cba rn
# */5 * * * * rm -rf /home/k/services/code.eutychia.org/logs/**/*.log
```

## internal gitlab runner

after much fucking brainworming heres what a `runner/config.toml` looks like for internal runner

register it with http://web/ so that you can get past registration and generate a token for it then edit config

and restart the service

```
concurrent = 1
check_interval = 0

[session_server]
  session_timeout = 1800

[[runners]]
  name = "THERUNNERNAME"
  url = "http://codeeutychiaorg_web_1/"
  token = "THIS_WILL_BE_GENERATED_ALREADY"
  executor = "docker"
  clone_url = "http://codeeutychiaorg_web_1/"
  [runners.custom_build_dir]
  [runners.cache]
    [runners.cache.s3]
    [runners.cache.gcs]
    [runners.cache.azure]
  [runners.docker]
    tls_verify = false
    image = "docker:20.10.11"
    privileged = false
    disable_entrypoint_overwrite = false
    oom_kill_disable = false
    disable_cache = false
    volumes = ["/cache"]
    shm_size = 0
    network_mode = "external"
```
