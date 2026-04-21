FROM deathwalker66/alpine

LABEL Maintainer="CatDEV <dev.catnet@gmail.com>"

### COPY
COPY ./PRC/profile /etc/profile
COPY ./CFG/samba/smb.conf /CFG/samba/
COPY SCP /SCP

### [ RUN ]
### [!]: Replace \ + && with ;\
RUN set -eux ;\  
### GNU C and C++ Compiler
    apk --no-cache add \
    samba \
    samba-common-tools ;\   
### Create Directory for SHARE
    mkdir /SMB ;\
### Add SMB User to System
    addgroup -g 1000 smbuser && adduser -D -H -G smbuser -s /bin/false -u 1000 smbuser ;\
### Add SMB User to Samba
    echo -e "smbpass\nsmbpass" | smbpasswd -a -s -c /CFG/samba/smb.conf smbuser ;\
### Add Log File
    cd /var/log ;\
    mkdir -p samba ;\
    cd samba ;\
    touch log.smbd ;\
    chmod 777 log.smbd ;\
### Set Script Dir
    chmod +x /SCP/* ;\
### Set COM Dir
    chmod -R 777 /COM ;\   
### Clean [!]
    /SCP/clean.sh

### [ VOLUME ]
VOLUME /SMB /CFG

### [ EXPOSE ]
EXPOSE 22 135/tcp 137/udp 138/udp 139/tcp 445/tcp

### [ ENTRYPOINT ]
ENTRYPOINT ["/usr/bin/dumb-init", "--"]

### [ CMD ]
CMD ["/SCP/entrypoint.sh"]
