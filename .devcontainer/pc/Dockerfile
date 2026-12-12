# 練習用の Linux（pc）。AlmaLinux 10。ユーザー student（パスワード linuxlab・sudo はパスワードを聞く）。
# man のページを入れるため、dnf の「文書を入れない」設定を外してから入れる（入っていたものは入れ直す）。
# 教材（リポジトリの materials）をホームの ~/materials に入れる（作るときの場所はリポジトリの直下）。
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
# 時刻は日本の時刻（JST）、言語は英語のまま文字は UTF-8（日本語の教材を less でも読める。エラーの文は講義と同じ英語）
RUN ln -sf /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && echo "LANG=C.UTF-8" > /etc/locale.conf
ENV LANG=C.UTF-8
RUN useradd -m -s /bin/bash -G wheel student \
    && echo 'student:linuxlab' | chpasswd
COPY --chown=student:student materials /home/student/materials
# Codespaces が入れる /etc/profile.d/codespaces.sh は、ログインのたびに /workspaces/linux-lab へ移る。
# su - hanako などで別のユーザーになったときは、ふつうの Linux と同じく、そのユーザーのホームに入るように戻す（2026-12-12）
RUN printf '%s\n' '# student 以外でログインしたときは、ホームに入る（Codespaces の codespaces.sh の cd を戻す）' \
      'if [ "$(id -un)" != student ] && [ "$PWD" = /workspaces/linux-lab ]; then cd ~ 2>/dev/null || true; fi' \
      > /etc/profile.d/zz-linuxlab-home.sh
CMD ["/usr/sbin/init"]
