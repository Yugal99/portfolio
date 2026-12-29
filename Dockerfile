# Static portfolio site served by nginx.
FROM nginx:1.27-alpine

# Drop the nginx default pages, then add only the files that should be public.
RUN rm -rf /usr/share/nginx/html/*
COPY index.html Yugal_photo.jpg Yugal_Limbu_Resume.pdf /usr/share/nginx/html/
COPY writeups/ /usr/share/nginx/html/writeups/

EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost/ >/dev/null || exit 1
