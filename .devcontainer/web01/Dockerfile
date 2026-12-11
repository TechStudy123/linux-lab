# 社内サーバー（web01）。AlmaLinux 10。sshd が動き、ユーザー student（パスワード linuxlab）で入れる。
# Web サーバー（httpd）は入れていない（第7章で受講者が dnf で入れる）。
# 教材（リポジトリの materials）をホームの ~/materials に入れる（第8章の壊すスクリプトを web01 の中で読んで実行する）。
FROM almalinux:10
RUN sed -i '/^tsflags=nodocs/d' /etc/dnf/dnf.conf \
    && dnf install -y \
      sudo passwd shadow-utils vim-enhanced nano man-db man-pages less curl which hostname procps-ng psmisc \
      iproute findutils diffutils util-linux openssh-server openssh-clients systemd ncurses \
    && dnf clean all \
    && systemctl enable sshd
# 時刻は日本の時刻（JST）、言語は英語のまま文字は UTF-8（日本語の教材を less でも読める。エラーの文は講義と同じ英語）
RUN ln -sf /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && echo "LANG=C.UTF-8" > /etc/locale.conf
ENV LANG=C.UTF-8
RUN useradd -m -s /bin/bash -G wheel student \
    && echo 'student:linuxlab' | chpasswd
COPY --chown=student:student materials /home/student/materials
CMD ["/usr/sbin/init"]
