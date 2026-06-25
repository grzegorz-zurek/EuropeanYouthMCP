FROM gradle:8.6-jdk21

WORKDIR /app

# Install Node.js and Chromium system deps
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

RUN gradle build

# Pre-download only Chromium to custom path
RUN mkdir -p /playwright-browsers && \
    PLAYWRIGHT_BROWSERS_PATH=/playwright-browsers npx playwright install chromium

ENV PLAYWRIGHT_BROWSERS_PATH=/playwright-browsers

EXPOSE 8080

CMD ["gradle", "run"]
