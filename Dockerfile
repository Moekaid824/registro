FROM node:24-bookworm-slim AS web
WORKDIR /build
COPY frontend/package*.json ./
RUN npm ci --no-audit --no-fund
COPY frontend/ ./
ARG SUPABASE_URL
ARG SUPABASE_PUBLISHABLE_KEY
ENV NEXT_TELEMETRY_DISABLED=1 NEXT_PUBLIC_API_URL=/gateway
RUN node -e 'if(!/^https:\/\/[a-z0-9-]+\.supabase\.co\/?$/.test(process.env.SUPABASE_URL)||!process.env.SUPABASE_PUBLISHABLE_KEY?.startsWith("sb_publishable_"))throw Error("Check Supabase URL and publishable key")' && \
    NEXT_PUBLIC_SUPABASE_URL="$SUPABASE_URL" NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY="$SUPABASE_PUBLISHABLE_KEY" npm run build

FROM python:3.12-slim-bookworm
WORKDIR /srv
COPY --from=web /usr/local/bin/node /usr/local/bin/node
RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 libatomic1 ca-certificates tzdata && rm -rf /var/lib/apt/lists/*
COPY backend/portfolio-requirements.txt ./
RUN pip install --no-cache-dir -r portfolio-requirements.txt && node --version
COPY backend/ ./backend/
COPY --from=web --chown=10001:10001 /build/.next/standalone/ ./web/
COPY --from=web --chown=10001:10001 /build/.next/static/ ./web/.next/static/
COPY --from=web --chown=10001:10001 /build/public/ ./web/public/
COPY start-portfolio.sh ./
ENV NEXT_TELEMETRY_DISABLED=1 NODE_ENV=production PYTHONUNBUFFERED=1
USER 10001:10001
EXPOSE 10000
CMD ["bash","start-portfolio.sh"]
