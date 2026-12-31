# oc_ntp

## Install Procedure


```
curl -s https://api.github.com/repos/ABalanuta/oc_ntp/releases/latest \
| grep "browser_download_url.*deb" \
| cut -d : -f 2,3 \
| tr -d \" \
| wget -i -
sudo apt update
sudo dpkg -i --force-confmiss oc-ntp_*.deb
sudo apt-get install -fy
rm oc-ntp_*.deb

```

## Time servers

Google, Facebook, NIST and CMU (all marked `prefer`), plus Cloudflare and the OpenChirp VPN server. See `src/etc/ntp.conf`.

## Gateways with a GPS pulse

Add these two lines to `/etc/ntp.conf` (they need `/dev/pps0`) and restart `ntp`:

```
server 127.127.22.0 minpoll 4 maxpoll 4
fudge 127.127.22.0 refid PPS
```

`ntp` only follows the pulse while at least one `prefer` server is reachable.
When upgrading such a gateway, keep its own file: `sudo dpkg -i --force-confold oc-ntp_*.deb`.

## Check Sync

```
ntpstat

ntpq -pn
```

## Removing 
```
dpkg --purge oc-ntp
```
