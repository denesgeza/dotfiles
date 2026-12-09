To install you need the following steps:
it run the following command in your terminal:

Step 1: Update the root-owned config and create the service file:

```sh
sudo install -m 644 "$HOME/.config/kanata/config.kbd" /var/lib/kanata/config.kbd
sudo mkdir -p /usr/local/lib/systemd/system
sudo nano /usr/local/lib/systemd/system/kanata.service
```

Paste and save:

kanata.service
```
[Unit]
Description=Kanata keyboard remapper

[Service]
ExecStart=/usr/bin/kanata --cfg /var/lib/kanata/config.kbd
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

```sh
sudo install -d -m 755 /var/lib/kanata
sudo install -m 644 "$HOME/.config/kanata/config.kbd" /var/lib/kanata/config.kbd
sudo systemctl reset-failed kanata.service
sudo systemctl start kanata.service
systemctl status kanata.service --no-pager
```
