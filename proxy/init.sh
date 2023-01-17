#!/bin/bash

# ARM64 setup script for the proxy

# Update the system and install dependencies
apt update -y && apt upgrade -y
apt install -y wget wireguard debian-keyring debian-archive-keyring apt-transport-https

# Generate private key
wg genkey | tee /etc/wireguard/private.key
chmod go= /etc/wireguard/private.key

# Generate public key
cat /etc/wireguard/private.key | wg pubkey | tee /etc/wireguard/public.key

# Setup wireguard interface
echo "[Interface]" > /etc/wireguard/wg0.conf
echo "Address = 10.8.0.2/24" >> /etc/wireguard/wg0.conf
echo "Address = fd0d:86fa:c3bc::2/64" >> /etc/wireguard/wg0.conf
echo "PrivateKey = $(cat /etc/wireguard/private.key)" >> /etc/wireguard/wg0.conf
echo "ListenPort = 51820" >> /etc/wireguard/wg0.conf # make sure to allow this udp on OCI firewall
echo "" >> /etc/wireguard/wg0.conf
echo "[Peer]" >> /etc/wireguard/wg0.conf
echo "PublicKey = ABC=" >> /etc/wireguard/wg0.conf
echo "AllowedIPs = 10.8.0.0/24, fd0d:86fa:c3bc::/64" >> /etc/wireguard/wg0.conf
echo "Endpoint = example.com:51820" >> /etc/wireguard/wg0.conf
echo "PersistentKeepalive = 25" >> /etc/wireguard/wg0.conf

# Enable wireguard on boot and start it
systemctl enable --now wg-quick@wg0

# Caddy setup with official repo
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' | gpg --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' | tee /etc/apt/sources.list.d/caddy-stable.list
apt update
apt install -y caddy

# Custom caddy build
wget --output-document caddy "https://caddyserver.com/api/download?os=linux&arch=arm64&p=github.com%2Fmholt%2Fcaddy-l4&p=github.com%2Fcaddy-dns%2Fgandi&idempotency=96688401128733"
chmod +x caddy
mv caddy /usr/local/bin
systemctl enable caddy

# Override caddy service file
echo "[Service]" > /etc/systemd/system/caddy.service.d/override.conf
echo "Environment=\"GANDI_API_TOKEN=$GANDI_API_TOKEN\"" >> /etc/systemd/system/caddy.service.d/override.conf
echo "ExecStart=" >> /etc/systemd/system/caddy.service.d/override.conf
echo "ExecStart=/usr/local/bin/caddy run --environ --config /etc/caddy/Caddyfile.json" >> /etc/systemd/system/caddy.service.d/override.conf
echo "ExecReload=" >> /etc/systemd/system/caddy.service.d/override.conf
echo "ExecReload=/usr/local/bin/caddy reload --environ --config /etc/caddy/Caddyfile.json" >> /etc/systemd/system/caddy.service.d/override.conf

echo "{\"logging\": {\"logs\": {\"default\": {\"writer\": {\"filename\": \"/dev/null\",\"output\": \"file\"},\"level\": \"DEBUG\",\"exclude\": [\"http.log.access.jukefr\"]},\"jukefr\": {\"writer\": {\"filename\": \"/dev/null\",\"output\": \"file\"},\"level\": \"DEBUG\",\"include\": [\"http.log.access.jukefr\"]}}},\"apps\": {\"layer4\": {\"servers\": {\"gitlabSSH\": {\"listen\": [\":22\"],\"routes\": [{\"handle\": [{\"handler\": \"proxy\",\"upstreams\": [{\"dial\": [\"10.8.0.1:2222\"]}]}]}]},\"gaming\": {\"listen\": [\":25565\"],\"routes\": [{\"handle\": [{\"handler\": \"proxy\",\"upstreams\": [{\"dial\": [\"10.8.0.1:25565\"]}]}]}]},\"wowlogin\": {\"listen\": [\":3724\"],\"routes\": [{\"handle\": [{\"handler\": \"proxy\",\"upstreams\": [{\"dial\": [\"10.8.0.1:3724\"]}]}]}]},\"wowworld\": {\"listen\": [\":8085\"],\"routes\": [{\"handle\": [{\"handler\": \"proxy\",\"upstreams\": [{\"dial\": [\"10.8.0.1:8085\"]}]}]}]},\"peertubeStreaming\": {\"listen\": [\":1935\"],\"routes\": [{\"handle\": [{\"handler\": \"proxy\",\"upstreams\": [{\"dial\": [\"10.8.0.1:1935\"]}]}]}]}}},\"http\": {\"servers\": {\"main\": {\"listen\": [\":443\"],\"routes\": [{\"match\": [{\"host\": [\"juke.fr\",\"*.juke.fr\",\"typeof.gay\",\"*.typeof.gay\",\"yasbitch.es\",\"*.yasbitch.es\",\"comfy.center\",\"*.comfy.center\",\"eutychia.org\",\"*.eutychia.org\"]}],\"group\": \"jukefr\",\"handle\": [{\"handler\": \"subroute\",\"routes\": [{\"handle\": [{\"handler\": \"reverse_proxy\",\"upstreams\": [{\"dial\": \"10.8.0.1:80\"}]}]}]}],\"terminal\": true}],\"logs\": {\"logger_names\": {\"juke.fr\": \"jukefr\"}}}}},\"tls\": {\"automation\": {\"policies\": [{\"subjects\": [\"juke.fr\",\"*.juke.fr\",\"comfy.center\",\"*.comfy.center\",\"eutychia.org\",\"*.eutychia.org\",\"typeof.gay\",\"*.typeof.gay\",\"yasbitch.es\",\"*.yasbitch.es\"],\"issuers\": [{\"module\": \"acme\",\"challenges\": {\"dns\": {\"provider\": {\"name\": \"gandi\",\"api_token\": \"{env.GANDI_API_TOKEN}\"}}}},{\"email\": \"caddy@juke.fr\",\"module\": \"zerossl\"}]}]}}}}" > /etc/caddy/Caddyfile.json

echo "Port 1022" >> /etc/ssh/sshd_config
systemctl restart sshd

ufw allow 80 # http
ufw allow 443 # https
ufw allow 1022 # ssh host
ufw allow 22 # ssh gitlab
ufw allow 1935 # peertube streaming
ufw allow 25565 # minecraft
ufw allow 3724 # wow login
ufw allow 8085 # wow world
ufw allow 51820/udp # wireguard
ufw enable
ufw reload

systemctl enable caddy
systemctl start caddy

# Don't forget to setup Firewall rules on provider side

echo "Proxy IP is $(curl -s ifconfig.me)"
echo "Proxy pubkey is $(cat /etc/wireguard/public.key)"