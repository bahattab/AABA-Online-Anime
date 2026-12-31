# syntax=docker/dockerfile:1
# Builds the Auto-Bangumi fork in apps/auto-bangumi (English/Arabic interface) on top of the
# upstream image of the same version, which already holds the Python runtime and dependencies.
# Keep the tag equal to the fork's base version: its backend/uv.lock must match the image's.
# Build context: apps/auto-bangumi

FROM node:24-alpine AS webui
WORKDIR /webui
RUN npm install --global pnpm@12.14.0
COPY webui ./
RUN pnpm install --frozen-lockfile && pnpm build

FROM ghcr.io/estrellaxd/auto_bangumi:4.0.2
COPY backend/src /app
COPY --from=webui /webui/dist /app/dist
