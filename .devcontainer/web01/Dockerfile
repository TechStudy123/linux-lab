# 社内サーバー（web01）。AlmaLinux 10。sshd が動き、ユーザー student（パスワード linuxlab）で入れる。
# Web サーバー（httpd）は入れていない（第7章で受講者が dnf で入れる）。
FROM almalinux:10
RUN sed -i '/^tsflags=nodocs/d' /etc/dnf/dnf.conf \
    && dnf install -y \
      sudo passwd shadow-utils vim-enhanced nano man-db man-pages less curl which hostname procps-ng psmisc \
      iproute findutils diffutils util-linux openssh-server openssh-clients systemd ncurses \
    && dnf clean all \
    && systemctl enable sshd
RUN useradd -m -s /bin/bash -G wheel student \
    && echo 'student:linuxlab' | chpasswd
CMD ["/usr/sbin/init"]
