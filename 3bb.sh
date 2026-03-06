apt install cmake
sudo apt update && sudo apt install libexpat1-dev
sudo apt install -y \
  libgstreamer1.0-dev \
  libgstreamer-plugins-base1.0-dev \
  gstreamer1.0-vaapi \
  libva-dev \
  libva-drm2 \
  libva-wayland2 \
  libva-x11-2 \
  pkg-config

git clone https://github.com/intel/ipu6-camera-bins
cd ipu6-camera-bins
git checkout v1.0.1-iot-arl-twl-asl-v6.12
# Runtime files
cd ..
mkdir -p /lib/firmware/intel/ipu
cp -r ipu6-camera-bins/lib/firmware/intel/ipu/*.bin /lib/firmware/intel/ipu
# For developers using engineer samples, try use unsigned FW if authenticate fail:
# cp -r ipu6-camera-bins/lib/firmware/intel/ipu/unsigned/*.bin /lib/firmware/intel/ipu
for lib in ipu6-camera-bins/lib/lib*.so.*; do \
  lib=${lib##*/}; \
  ln -s $lib ipu6-camera-bins/lib/${lib%.*}; \
done
cp -P ipu6-camera-bins/lib/lib* /usr/lib/
# Development files
mkdir -p /usr/include /usr/lib/pkgconfig
cp -r ipu6-camera-bins/include/* /usr/include/
cp -r ipu6-camera-bins/lib/pkgconfig/* /usr/lib/pkgconfig/


git clone  https://github.com/intel/ipu6-camera-hal
cd ipu6-camera-hal
git checkout v1.0.1-iot-arl-twl-asl-v6.12
cd ..

git clone https://github.com/intel/icamerasrc
cd icamerasrc
git checkout v1.0.1-iot-arl-twl-asl-v6.12
cd ..
cp ipu6-camera-hal/build.sh .
chmod +x build.sh
./build.sh -d --board ipu_mtl

cp -r ./out/ipu_mtl/install/etc/* /etc/
cp -r ./out/ipu_mtl/install/usr/include/* /usr/include/
cp -r ./out/ipu_mtl/install/usr/lib/* /usr/lib/
