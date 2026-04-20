# 우리 레이어의 linux-ti-staging-6.12/ 를 파일 검색 경로에 추가
# (am62xx-evc_7k_kpb01_cb/defconfig 가 meta-ti-bsp의 k3/defconfig 보다 우선됨)
FILESEXTRAPATHS:prepend := "${THISDIR}/linux-ti-staging-6.12:"

BRANCH:am62xx-evc_7k_kpb01_cb = "slim_lcd_debugging"

KERNEL_GIT_URI:am62xx-evc_7k_kpb01_cb = "git://github.com/Il-joong/ti-linux-kernal-6.12.17.git"
KERNEL_GIT_PROTOCOL:am62xx-evc_7k_kpb01_cb = "https"
KERNEL_GIT_BRANCH:am62xx-evc_7k_kpb01_cb = "branch=${BRANCH}"

SRCREV:am62xx-evc_7k_kpb01_cb = "${AUTOREV}"

LIC_FILES_CHKSUM:am62xx-evc_7k_kpb01_cb = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

