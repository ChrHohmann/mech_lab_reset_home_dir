# Reset Student Home Directory (RPi)

Dieses Projekt installiert ein Skript und einen systemd-Service, um das Home-Verzeichnis eines Nutzerkontos auf definierte Defaults zurückzusetzen.

## Installation (Raspberry Pi)

```bash
sudo apt update
sudo apt install -y git
sudo git clone https://github.com/ChrHohmann/mech_lab_reset_home_dir.git /opt/mech_lab_reset_home_dir
sudo install -m 0755 /opt/mech_lab_reset_home_dir/scripts/reset_home_dir.sh /usr/local/bin/reset_home_dir.sh
sudo install -m 0644 /opt/mech_lab_reset_home_dir/systemd/reset-stud-homedir.service /etc/systemd/system/reset-stud-homedir.service
sudo systemctl daemon-reload
sudo systemctl enable --now reset-stud-homedir.service
```

## Deinstallation

```bash
sudo systemctl disable --now reset-stud-homedir.service
sudo rm /etc/systemd/system/reset-stud-homedir.service
sudo systemctl daemon-reload
sudo rm /usr/local/bin/reset_home_dir.sh
```
