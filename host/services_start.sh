#!/usr/bin/env bash
echo ==================
echo load balancer
echo ==================
cd ./_traefik/
docker-compose pull
docker-compose up -d
# echo ==================
# echo eutychia.org/static
# echo ==================
# cd ../_static/
# docker-compose pull
# docker-compose up -d
echo ==================
echo photo.eutychia.org
echo ==================
cd ../photo.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo chat.eutychia.org
echo ==================
cd ../chat.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo audio.eutychia.org
echo ==================
cd ../audio.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo buckflizzard.eutychia.org
echo ==================
#cd ../buckflizzard.eutychia.org/
#docker-compose pull
#docker-compose up -d
echo ==================
echo cloud.eutychia.org
echo ==================
cd ../cloud.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo code.eutychia.org
echo ==================
cd ../code.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo gaming.eutychia.org
echo ==================
cd ../gaming.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo social.eutychia.org
echo ==================
cd ../social.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo status.eutychia.org
echo ==================
cd ../status.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo video.eutychia.org
echo ==================
cd ../video.eutychia.org/
docker-compose pull
docker-compose up -d
echo ==================
echo write.eutychia.org
echo ==================
cd ../write.eutychia.org/
docker-compose pull
docker-compose up -d
