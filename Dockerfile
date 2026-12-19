FROM nginx:1.30.9-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce
# Alpine fixes not yet in the base image (libxml2): Renovate pins the digest, so a
# rebuild alone does not pick them up.
RUN apk upgrade --no-cache

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
RUN rm -rf /usr/share/nginx/html/nginx /usr/share/nginx/html/k8s /usr/share/nginx/html/Dockerfile
