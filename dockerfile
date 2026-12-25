ARG BASE_IMAGE_TAG=12
ARG BASE_IMAGE=debian


FROM $BASE_IMAGE:$BASE_IMAGE_TAG

ARG BASE_IMAGE_TAG
ARG BASE_IMAGE

ENV BASE_IMAGE=$BASE_IMAGE
ENV BASE_IMAGE_TAG=$BASE_IMAGE_TAG

ENV DEBIAN_FRONTEND=noninteractive


# This block for debian. Corrects apt deb locations.
# Discovered problem with debian:11 debian:12
RUN if \
        [ "0$BASE_IMAGE" = '0debian' ] \
        && { \
            [ "0$BASE_IMAGE_TAG" = '010' ] \
            || [ "0$BASE_IMAGE_TAG" = '011' ]; \
        }; \
    then \
    #
    # SoF Debian 11 apt repo issue
    #
    printf '%s\n' \
      'deb http://archive.debian.org/debian bullseye main' \
      'deb http://archive.debian.org/debian-security bullseye-security main' \
      'deb http://archive.debian.org/debian bullseye-updates main' \
      > /etc/apt/sources.list; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*; \
    apt-get -o Acquire::Check-Valid-Until=false update; \
    \
    cat /etc/apt/sources.list; \
    grep -R -n 'deb.debian.org\|security.debian.org\|archive.debian.org' /etc/apt/; \
    #
    # EoF Debian 11 apt repo issue
    #
  fi;


RUN apt update; \
    apt upgrade -y; \
  apt-get install -y --no-install-recommends \
    systemd \
    openssh-server \
    avahi-daemon \
    dbus \
    cron \
    rsyslog \
    udev \
    acpid \
    \
    apt-transport-https \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    \
    network-manager \
    sshpass \
    python3-pip \
    sudo \
    tzdata; \
  rm -rf /var/lib/apt/lists/*;


# Configure SSH server
RUN mkdir -p /var/run/sshd \
  && echo 'root:admin' | chpasswd \
  && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
  && echo "PermitEmptyPasswords yes" >> /etc/ssh/sshd_config \
  && rm \
    /etc/ssh/ssh_host_ed25519_key \
    /etc/ssh/ssh_host_ed25519_key.pub \
    /etc/ssh/ssh_host_rsa_key \
    /etc/ssh/ssh_host_rsa_key.pub


EXPOSE 22


CMD ["/lib/systemd/systemd"]
