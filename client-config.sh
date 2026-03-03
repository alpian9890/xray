cat <<'SCRIPT' > /usr/local/etc/xray/config.json
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    { "port": 10808, "listen": "127.0.0.1", "protocol": "socks", "settings": { "udp": true } },
    { "port": 10809, "listen": "127.0.0.1", "protocol": "http" }
  ],
  "outbounds": [
    {
      "protocol": "vless",
      "tag": "proxy",
      "settings": {
        "vnext": [
          {
            "address": "103.253.212.145",
            "port": 443,
            "users": [ { "id": "42e702e1-b5ef-4ede-a916-fe2310ee81f0", "encryption": "none", "flow": "xtls-rprx-vision" } ]
          }
        ]
      },
      "streamSettings": {
        "network": "tcp",
        "security": "reality",
        "realitySettings": {
          "serverName": "www.microsoft.com",
          "publicKey": "ojyzalfyYL5WPfYrPjPHr5PPnK8JFGyk61RdCuhhkzw",
          "fingerprint": "chrome"
        }
      }
    },
    { "protocol": "freedom", "tag": "direct" }
  ],
  "routing": {
    "domainStrategy": "AsIs",
    "rules": [
      { "type": "field", "outboundTag": "direct", "port": "22" },
      { "type": "field", "outboundTag": "proxy", "network": "tcp,udp" }
    ]
  }
}
SCRIPT
