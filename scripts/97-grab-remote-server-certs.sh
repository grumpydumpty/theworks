#!/bin/bash

SRV=$1

if [ -z "$SRV" ]; then
    echo "Usage: $0 <server>"
    exit 1
fi
openssl s_client -connect ${SRV}:443 -servername ${SRV} -showcerts < /dev/null 2> /dev/null | while openssl x509 -outform pem 2> /dev/null >> ${SRV}.pem; do :; done
cp ${SRV}.pem /usr/local/share/ca-certificates/metro/${SRV}.crt
update-ca-certificates
echo "Certificate for ${SRV} added to trusted store."
