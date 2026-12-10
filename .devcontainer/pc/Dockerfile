# 練習用の Linux（pc）。AlmaLinux 10。ユーザー student（パスワード linuxlab・sudo はパスワードを聞く）。
# man のページを入れるため、dnf の「文書を入れない」設定を外してから入れる（入っていたものは入れ直す）。
FROM almalinux:10
RUN sed -i '/^tsflags=nodocs/d' /etc/dnf/dnf.conf \
    && dnf install -y \
      sudo passwd shadow-utils vim-enhanced nano man-db man-pages less curl wget python3 \
      tar gzip zip unzip which hostname procps-ng psmisc iproute iputils findutils diffutils file \
      util-linux openssh-clients bash-completion systemd ncurses git \
    && dnf install -y --allowerasing coreutils coreutils-common \
    && dnf reinstall -y bash grep sed gawk findutils tar gzip procps-ng util-linux shadow-utils sudo openssh-clients coreutils \
    && (rpm -q vim-minimal >/dev/null && rpm -e --nodeps vim-minimal || true) \
    && dnf clean all \
    && (mandb -q || true)
RUN useradd -m -s /bin/bash -G wheel student \
    && echo 'student:linuxlab' | chpasswd
CMD ["/usr/sbin/init"]
