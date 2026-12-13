#!/bin/bash

envsubst < /app/ogn-template.conf > /app/rtlsdr-ogn/Template.conf

/etc/init.d/rtlsdr-ogn start

cd /app/rtlsdr-ogn

# debians procServ can't listen publically.. proxy it
socat TCP-LISTEN:50000,fork,bind=$(hostname -i) TCP4:localhost:50000 &
socat TCP-LISTEN:50001,fork,bind=$(hostname -i) TCP4:localhost:50001 &
socat TCP-LISTEN:50011,fork,bind=$(hostname -i) TCP4:localhost:50011 &
socat TCP-LISTEN:50012,fork,bind=$(hostname -i) TCP4:localhost:50012
