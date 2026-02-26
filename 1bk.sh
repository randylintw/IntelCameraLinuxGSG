sudo apt install quilt libssl-dev kernel-wedge liblz4-tool libelf-dev flex bison git

sudo git clone https://github.com/intel/linux-kernel-overlay.git
cd linux-kernel-overlay
sudo git checkout lts-overlay-v6.12.36-ubuntu-250711T071314Z
sudo ./build.sh -r no -t lts-overlay-v6.12.36-ubuntu-250711T071314Z -b 1000 -c lts

