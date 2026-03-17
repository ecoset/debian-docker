#!/bin/bash

docker run --rm -it \
	--network host \
	--privileged \
	-v /dev/bus/usb:/dev/bus/usb \
	-v ~/Public:/root/Public \
	my-debian bash && exit
