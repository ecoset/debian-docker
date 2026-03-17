# Используем Debian 12
FROM debian:12

# Обновляем систему и устанавливаем полезные инструменты
RUN apt update && \
    apt install -y \
        net-tools \
        iputils-ping \
        wireless-tools \
        aircrack-ng \
        iw \
        sudo \
        pciutils \
        usbutils \
        git \
        curl \
        wget \
        neovim \
        bash-completion \
        gnupg \
        lsb-release \
        python3-pip \
        python3-venv \
        nmap \
        wireshark \
        tcpdump \
        screen \
        locales \
        python3-full && \
    apt clean

RUN python3 -m venv /venv


# Опционально: создаем рабочую директорию
WORKDIR /root


# Добавляем venv в PATH
ENV PATH="/venv/bin:$PATH"


# Проброс порта (в docker run)
EXPOSE 2525

# Установка языка и локали (если нужно)
RUN echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && \
    locale-gen && \
    update-locale LANG=en_US.UTF-8

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# По умолчанию запускаем bash
CMD ["/bin/bash"]
