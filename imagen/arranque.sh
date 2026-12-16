#!/bin/bash
# Se ejecuta cada vez que arranca un contenedor. Hace el papel que en una
# máquina real hace systemd: preparar la red y lanzar los servicios.

if [ "$ROL" = "server" ]; then
    # server usa directamente los DNS de Google, sin pasar por el DNS
    # interno de Docker, para que el tráfico DNS sea el de un equipo real.
    printf 'nameserver 8.8.8.8\nnameserver 8.8.4.4\n' > /etc/resolv.conf

    # Quitar las reglas NAT que Docker añade para ese DNS interno: el
    # cortafuegos debe empezar completamente vacío.
    iptables -t nat -F
    iptables -t nat -X

    # Cargar las reglas guardadas, si ya se ha instalado iptables-persistent
    if [ -x /usr/sbin/netfilter-persistent ]; then
        netfilter-persistent start
    fi

    # Servidor SSH en primer plano: mantiene vivo el contenedor
    mkdir -p /run/sshd
    exec /usr/sbin/sshd -D -e
fi

# cliente: no ofrece ningún servicio, solo espera
exec sleep infinity
