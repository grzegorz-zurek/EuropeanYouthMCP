FROM gradle:8.6-jdk21

WORKDIR /app

# Install Node.js and Chromium system deps
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs \
    libxcursor1 \
    libxrandr2 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libdbus-1-3 \
    libxkbcommon0 \
    libatspi2.0-0 \
    libxdamage1 \
    libxcomposite1 \
    libxfixes3 \
    libxext6 \
    libxrender1 \
    libgbm1 \
    libcairo2 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libgtk-3-0 && \
    rm -rf /var/lib/apt/lists/*

COPY . .

RUN gradle build

# Pre-download only Chromium
RUN npx playwright install chromium --with-deps

EXPOSE 8080

CMD ["gradle", "run"]
