# 커스텀 Git 저장소 사용 (GitHub - HTTPS)
BRANCH:am62xx-evc_7k_kpb01_cb = "slim_lcd_debugging"
# git:// scheme + protocol=https 조합이 bitbake git fetcher의 올바른 형식
# https:// 를 직접 쓰면 tarball fetcher로 인식되어 sha256sum을 요구함
KERNEL_GIT_URI:am62xx-evc_7k_kpb01_cb = "git://github.com/Il-joong/ti-linux-kernal-6.12.17.git"
KERNEL_GIT_PROTOCOL:am62xx-evc_7k_kpb01_cb = "https"
KERNEL_GIT_BRANCH:am62xx-evc_7k_kpb01_cb = "branch=${BRANCH}"
# git 레포지토리는 SRCREV로 검증 (sha256sum 불필요)
# AUTOREV: 항상 최신 커밋 사용 (개발 중 편의용)
# 릴리즈 시에는 아래처럼 특정 커밋으로 고정 권장:
# SRCREV:am62xx-evc_7k_kpb01_cb = "실제커밋해시"
SRCREV:am62xx-evc_7k_kpb01_cb = "${AUTOREV}"

# 라이선스 파일 체크 (원본 값 유지, Git 저장소에 파일이 있어야 함)
LIC_FILES_CHKSUM:am62xx-evc_7k_kpb01_cb = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

