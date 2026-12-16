FROM dhi.io/httpd:2.4.72-debian13@sha256:2d87561fb3e7880fc576a4049dc3da5fc4689d567b49477291ade1b48ce2f893

LABEL builder.cleanup.policy=matrikkelen

# DHI-imaget er minimalt (ingen shell/pakkebehandler), inkluderer tzdata og kjører som ikke-root
ENV TZ=Europe/Oslo

COPY httpd.conf /usr/local/apache2/conf/httpd.conf

# Samme bruker som DHI-imaget bruker som standard (www-data).
USER 65532
