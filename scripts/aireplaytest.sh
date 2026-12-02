sudo systemctl stop NetworkManager wpa_supplicant
sudo ip link set wlp0s20f3 down
sudo iw wlp0s20f3 set monitor control
sudo ip link set wlp0s20f3 up

sudo aireplay-ng --test wlp0s20f3

sudo ip link set wlp0s20f3 down
sudo iw wlp0s20f3 set type managed
sudo ip link set wlp0s20f3 up
sudo systemctl start NetworkManager wpa_supplicant