gst-launch-1.0 icamerasrc num-buffers=100 scene-mode=auto device-name=isx031-1 io-mode=mmap printfps=true ! 'video/x-raw,format=UYVY,width=1920,height=1536' ! fakesink
pause
gst-launch-1.0 icamerasrc num-buffers=6000 scene-mode=auto device-name=isx031-1 io-mode=mmap printfps=true ! 'video/x-raw,format=UYVY,width=1920,height=1536' ! glimagesink sync=false

