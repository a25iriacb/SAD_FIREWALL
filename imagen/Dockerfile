# Imagen común para "server" y "cliente": un Ubuntu 24.04 con las
# herramientas de red que se usan en la práctica.
FROM ubuntu:24.04

# La imagen oficial de Ubuntu viene sin páginas de manual. Las activamos,
# porque en la práctica se consulta "man iptables-extensions".
RUN rm -f /etc/dpkg/dpkg.cfg.d/excludes \
 && if [ "$(dpkg-divert --truename /usr/bin/man)" = "/usr/bin/man.REAL" ]; then \
        rm -f /usr/bin/man; \
        dpkg-divert --quiet --remove --rename /usr/bin/man; \
    fi

# iptables-persistent NO se instala aquí: se hace durante la práctica.
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        iptables iproute2 iputils-ping dnsutils curl wget ca-certificates \
        openssh-server openssh-client netcat-openbsd \
        sudo nano less man-db bash-completion whiptail apt-utils tzdata \
 && ln -sf /usr/share/zoneinfo/Europe/Madrid /etc/localtime

# Usuario de trabajo: asir / abc123.  (con sudo sin contraseña)
RUN useradd -m -s /bin/bash -G sudo asir \
 && echo 'asir:abc123.' | chpasswd \
 && echo 'asir ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/asir \
 && chmod 440 /etc/sudoers.d/asir \
 && echo 'LANG=C.UTF-8' > /etc/default/locale

# Servidor SSH: con contraseña y sin acceso directo de root
RUN printf 'PermitRootLogin no\nPasswordAuthentication yes\nUseDNS no\n' \
        > /etc/ssh/sshd_config.d/practica.conf

COPY arranque.sh /usr/local/sbin/arranque.sh
RUN chmod 755 /usr/local/sbin/arranque.sh
CMD ["/usr/local/sbin/arranque.sh"]
