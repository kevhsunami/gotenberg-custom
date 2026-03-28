FROM gotenberg/gotenberg:8

USER root

RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends wget unzip fontconfig \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /usr/share/fonts/custom

# Barlow — Google Fonts
RUN wget -q "https://fonts.google.com/download?family=Barlow" -O /tmp/Barlow.zip \
    && unzip -q /tmp/Barlow.zip -d /tmp/Barlow \
    && find /tmp/Barlow -name "*.ttf" -exec cp {} /usr/share/fonts/custom/ \; \
    && rm -rf /tmp/Barlow.zip /tmp/Barlow

# Satoshi — Fontshare
RUN wget -q "https://api.fontshare.com/v2/fonts/download/satoshi" -O /tmp/Satoshi.zip \
    && unzip -q /tmp/Satoshi.zip -d /tmp/Satoshi \
    && find /tmp/Satoshi -name "*.ttf" -exec cp {} /usr/share/fonts/custom/ \; \
    && rm -rf /tmp/Satoshi.zip /tmp/Satoshi

# Rebuild font cache so LibreOffice picks up the new fonts
RUN fc-cache -f -v

USER gotenberg
