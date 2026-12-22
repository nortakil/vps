FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV USER=prvr
ENV PASSWORD=praveer123
# Install XFCE desktop, xrdp, and basic tools
RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies xrdp dbus-x11 sudo \
    supervisor curl wget unzip nano \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Create user and set password
RUN useradd -m -s /bin/bash $USER && \
    echo "$USER:$PASSWORD" | chpasswd && \
    adduser $USER sudo

# Configure xrdp to start XFCE
RUN echo "xfce4-session" > /home/$USER/.xsession && \
    chown $USER:$USER /home/$USER/.xsession && \
    sed -i 's/port=3389/port=3389/g' /etc/xrdp/xrdp.ini && \
    adduser xrdp ssl-cert

# Start script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 3389
CMD ["/start.sh"]
