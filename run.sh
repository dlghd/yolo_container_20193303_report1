#!/bin/bash

IMAGE_URL=$1

if [ -z "$IMAGE_URL" ]; then
    echo "Error: 이미지 URL을 입력하세요."
    exit 1
fi

wget -O input.jpg "$IMAGE_URL"

./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show
