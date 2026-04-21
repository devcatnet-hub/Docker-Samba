#!/bin/bash

/usr/sbin/sshd -D &
smbd --foreground --no-process-group --configfile /CFG/samba/smb.conf &
nmbd --foreground --no-process-group --configfile /CFG/samba/smb.conf
