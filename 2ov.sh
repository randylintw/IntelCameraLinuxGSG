sudo apt update
sudo apt upgrade

echo "
deb https://download.01.org/intel-linux-overlay/ubuntu noble main non-free multimedia kernels
deb-src https://download.01.org/intel-linux-overlay/ubuntu noble main non-free multimedia kernels
" |sudo tee -a /etc/apt/sources.list.d/intel-arl.list


sudo wget https://download.01.org/intel-linux-overlay/ubuntu/E6FA98203588250569758E97D176E3162086EE4C.gpg -O /etc/apt/trusted.gpg.d/arl.gpg

echo "Package: *
Pin: release o=intel-iot-linux-overlay-noble
Pin-Priority: 2000
" |sudo tee -a /etc/apt/preferences.d/intel-arl


export DEBIAN_FRONTEND=noninteractive

sudo apt install gstreamer1.0-plugins-bad gstreamer1.0-plugins-bad-apps libgstreamer-plugins-bad1.0-0 libgstreamer-plugins-bad1.0-dev -y --allow-downgrades

libvpl-tools 
