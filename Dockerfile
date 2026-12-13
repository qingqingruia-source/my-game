FROM barichello/godot-ci:4.4.1 AS build
WORKDIR /build
COPY godot-render.zip .
RUN apt-get update && apt-get install -y unzip && unzip godot-render.zip && mkdir -p web && cd godot-render/game && godot --headless --export-release "Web" ../../web/index.html
FROM barichello/godot-ci:4.4.1
RUN apt-get update && apt-get install -y nginx gettext-base unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=build /build/web ./web
COPY godot-render.zip .
RUN unzip godot-render.zip && mv godot-render/game ./game && mv godot-render/nginx.conf.template godot-render/start.sh . && chmod +x start.sh
CMD ["./start.sh"]
