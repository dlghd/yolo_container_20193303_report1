FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# 기본 패키지 설치
RUN apt-get update && apt-get install -y \
    git \
    wget \
    build-essential \
    libopencv-dev \
    && rm -rf /var/lib/apt/lists/*

# darknet 소스 복사
COPY darknet /darknet
WORKDIR /darknet

# Makefile에서 GPU, CUDNN, OPENCV 비활성화
RUN sed -i 's/OPENCV=1/OPENCV=0/' Makefile && \
    sed -i 's/GPU=1/GPU=0/' Makefile && \
    sed -i 's/CUDNN=1/CUDNN=0/' Makefile && \
    sed -i 's/CUDNN_HALF=1/CUDNN_HALF=0/' Makefile

# Darknet 빌드
RUN make

# YOLO weights 다운로드
RUN wget https://pjreddie.com/media/files/yolov3.weights

# 실행 스크립트 복사
COPY run.sh /darknet/run.sh
RUN chmod +x /darknet/run.sh

ENTRYPOINT ["./run.sh"]
