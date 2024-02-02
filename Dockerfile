FROM ubuntu:jammy

RUN apt update -y && \
    DEBIAN_FRONTEND=noninteractive apt install -y bsdmainutils gcc gcc-aarch64-linux-gnu  git lcab make dos2unix curl bzip2

RUN mkdir /build

RUN curl -L https://github.com/rhboot/shim/releases/download/15.8/shim-15.8.tar.bz2 --output /build/shim-15.8.tar.bz2 || exit 1
# COPY shim-15.8.tar.bz2 /build/

COPY . orig
COPY build_shim_x64 build_shim_aa64 build_shim.inc MiraySoftwareAG2023.DER.cer sbat.miray.csv /build/

RUN mkdir /build/shim-patches
COPY shim-patches/ /build/shim-patches/

WORKDIR /build

RUN chmod +x build_shim_x64 && \
    ./build_shim_x64

RUN chmod +x build_shim_aa64 && \
    ./build_shim_aa64

WORKDIR /

RUN hexdump -Cv /orig/shim_mirayx64.efi > orig.x64.hex && \
    hexdump -Cv /build/shim_mirayx64.efi > build.x64.hex && \
    diff -u orig.x64.hex build.x64.hex

RUN hexdump -Cv /orig/shim_mirayaa64.efi > orig.aa64.hex && \
    hexdump -Cv /build/shim_mirayaa64.efi > build.aa64.hex && \
    diff -u orig.aa64.hex build.aa64.hex

