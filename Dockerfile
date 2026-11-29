FROM dhi.io/httpd:2.4.71-debian13@sha256:cc2cdd58963ab43ac69f9054e9fdc59e1eb6a221583f990e89de3fe3f6ce23de

LABEL builder.cleanup.policy=matrikkelen

# DHI-imaget er minimalt (ingen shell/pakkebehandler), inkluderer tzdata og kjører som ikke-root
ENV TZ=Europe/Oslo

COPY httpd.conf /usr/local/apache2/conf/httpd.conf

# Samme bruker som DHI-imaget bruker som standard (www-data).
USER 65532
