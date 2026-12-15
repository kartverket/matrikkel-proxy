FROM dhi.io/httpd:2.4.72-debian13@sha256:e13caeea0a6bff53e083eac410bd95b4566edfe1e2b204ca805cb8ba0d1a7597

LABEL builder.cleanup.policy=matrikkelen

# DHI-imaget er minimalt (ingen shell/pakkebehandler), inkluderer tzdata og kjører som ikke-root
ENV TZ=Europe/Oslo

COPY httpd.conf /usr/local/apache2/conf/httpd.conf

# Samme bruker som DHI-imaget bruker som standard (www-data).
USER 65532
