#!/bin/bash

smbd --foreground --no-process-group --log-stdout --configfile /CFG/samba/smb.conf &
nmbd --foreground --no-process-group --log-stdout --configfile /CFG/samba/smb.conf
