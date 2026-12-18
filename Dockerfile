FROM dhi.io/httpd:2.4.72-debian13@sha256:36fa829d16a2f062e59a1261b273059876deab157b1d0cc2e9b2cbb92453f29c

LABEL builder.cleanup.policy=matrikkelen

# DHI-imaget er minimalt (ingen shell/pakkebehandler), inkluderer tzdata og kjører som ikke-root
ENV TZ=Europe/Oslo

COPY httpd.conf /usr/local/apache2/conf/httpd.conf

# Samme bruker som DHI-imaget bruker som standard (www-data).
USER 65532
