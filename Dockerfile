FROM gradle:8.6-jdk21

WORKDIR /app

# Install Node.js and Chromium system deps only
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs \
        libxcursor1 \
        libgtk-3-0 \
        libpangocairo-1.0-0 \
        libcairo-gobject2 \
        libgdk-pixbuf-2.0-0 && \
    rm -rf /var/lib/apt/lists/*

COPY . .

# Pre-download only Chromium
RUN npx playwright install chromium
RUN gradle build

EXPOSE 8080

ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
CMD ["gradle", "run"]
