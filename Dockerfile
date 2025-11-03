# Rozszerzamy oficjalny obraz inventree (zamiast budować wszystko od zera)
FROM inventree/inventree:latest

USER root

# Zainstaluj systemowe zależności potrzebne do pycups/pyusb i builda rozszerzeń
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    python3-dev \
    libcups2-dev \
    libusb-1.0-0 \
    libusb-1.0-0-dev \
    pkg-config \
    usbutils \
    cups-client \
    && rm -rf /var/lib/apt/lists/*

# Zainstaluj Python-owe zależności / pluginy
RUN pip install --no-cache-dir pyusb[libusb1] pycups inventree-cups-plugin inventree-brother-plugin

# Przywróć użytkownika inventree (jeśli obraz oryginalny używa non-root user)
USER 1000
 