FROM dhi.io/httpd:2.4.72-debian13@sha256:b6e4fcf9b5c05bd1c518e8d0f84dcb1091e0c53b7d487ecd9f159ab9d22ce95c

LABEL builder.cleanup.policy=matrikkelen

# DHI-imaget er minimalt (ingen shell/pakkebehandler), inkluderer tzdata og kjører som ikke-root
ENV TZ=Europe/Oslo

COPY httpd.conf /usr/local/apache2/conf/httpd.conf

# Samme bruker som DHI-imaget bruker som standard (www-data).
USER 65532
