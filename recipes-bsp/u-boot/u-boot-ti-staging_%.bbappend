FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# 커스텀 Git 저장소 사용
# git:// scheme + protocol=https 조합이 bitbake git fetcher의 올바른 형식
# https:// 직접 사용 시 tarball fetcher로 인식되어 sha256sum 요구함
BRANCH:am62xx-evc_7k_kpb01_cb = "lcd_debugging"
BRANCH:am62xx-evc_7k_kpb01_cb-k3r5 = "lcd_debugging"
UBOOT_GIT_URI:am62xx-evc_7k_kpb01_cb = "git://github.com/Il-joong/ti-u-boot-2025.01-git.git"
UBOOT_GIT_URI:am62xx-evc_7k_kpb01_cb-k3r5 = "git://github.com/Il-joong/ti-u-boot-2025.01-git.git"
UBOOT_GIT_PROTOCOL:am62xx-evc_7k_kpb01_cb = "https"
UBOOT_GIT_PROTOCOL:am62xx-evc_7k_kpb01_cb-k3r5 = "https"
UBOOT_GIT_BRANCH:am62xx-evc_7k_kpb01_cb = "branch=${BRANCH}"
UBOOT_GIT_BRANCH:am62xx-evc_7k_kpb01_cb-k3r5 = "branch=${BRANCH}"

# git 레포지토리는 SRCREV로 검증 (sha256sum 불필요)
# 릴리즈 시에는 특정 커밋 해시로 고정 권장
SRCREV:am62xx-evc_7k_kpb01_cb = "${AUTOREV}"
SRCREV:am62xx-evc_7k_kpb01_cb-k3r5 = "${AUTOREV}"

# Custom board defconfig 추가
SRC_URI:append:am62xx-evc_7k_kpb01_cb = " \
    file://am62x_evc_7k_kpb01_cb_a53_defconfig \
    file://am62x_evc_7k_kpb01_cb_r5_defconfig \
"
SRC_URI:append:am62xx-evc_7k_kpb01_cb-k3r5 = " \
    file://am62x_evc_7k_kpb01_cb_r5_defconfig \
"

# A53 defconfig 설치
do_configure:prepend:am62xx-evc_7k_kpb01_cb() {
    if [ -n "${UBOOT_MACHINE}" ] && [ -f ${WORKDIR}/am62x_evc_7k_kpb01_cb_a53_defconfig ]; then
        mkdir -p ${S}/configs
        cp ${WORKDIR}/am62x_evc_7k_kpb01_cb_a53_defconfig ${S}/configs/
        bbnote "Copied custom A53 defconfig: am62x_evc_7k_kpb01_cb_a53_defconfig"
    fi
}

# R5 defconfig 설치 (k3r5 override 사용)
do_configure:prepend:k3r5() {
    if [ "${MACHINE}" = "am62xx-evc_7k_kpb01_cb-k3r5" ] && [ -f ${WORKDIR}/am62x_evc_7k_kpb01_cb_r5_defconfig ]; then
        mkdir -p ${S}/configs
        cp ${WORKDIR}/am62x_evc_7k_kpb01_cb_r5_defconfig ${S}/configs/
        bbnote "Copied custom R5 defconfig: am62x_evc_7k_kpb01_cb_r5_defconfig"
    fi
}
