# NAS の中で「できあがったもの」を包むだけのファイル（deploy/update-nas.ps1 が使う）。
#
# 組み立て（型の確認・テスト・esbuild・vite）は開発機で直接行い、NAS では COPY だけをする。
# NAS は空きメモリが少なく本番も動いているので、ここで pnpm や vite を動かさないこと。
# 土台の版は deploy/Dockerfile とそろえる。

FROM node:24.22.1-alpine AS api
ENV NODE_ENV=production \
    PORT=8080
WORKDIR /app
COPY api/dist ./dist
USER node
EXPOSE 8080
CMD ["node", "--enable-source-maps", "./dist/index.mjs"]

FROM nginx:1.27-alpine AS web
COPY web/public                       /usr/share/nginx/html
COPY web/nginx/proxy.conf             /etc/nginx/mikawa-proxy.conf
COPY web/nginx/default.conf           /etc/nginx/conf.d/default.conf
COPY web/nginx/security-headers.conf  /etc/nginx/mikawa-security-headers.conf
EXPOSE 80
