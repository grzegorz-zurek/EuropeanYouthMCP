FROM gradle:8.6-jdk21

WORKDIR /app

# Install Node.js for Playwright
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

COPY . .

RUN npx playwright install --with-deps chromium
RUN gradle build

EXPOSE 8080

CMD ["gradle", "run"]
