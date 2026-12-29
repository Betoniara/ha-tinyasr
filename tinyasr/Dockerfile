# Etap 1: nasz serwer (src/) z silnikiem TinyASR i modelem z ustalonego commita
FROM rust:1.94-slim-bookworm AS build
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src

ARG TINYASR_REV=39021c5372df3d311c9968583c60331e03ab097b
ARG MODEL=pl-cs-sk
RUN git init -q vendor/tinyasr && cd vendor/tinyasr \
    && git remote add origin https://github.com/dkaraush/tinyasr.git \
    && git sparse-checkout set --no-cone /Cargo.toml /README.md /LICENSE /src/ "/models/$MODEL.tzf.gz" /models/silero_vad.onnx.gz \
    && git fetch -q --depth 1 --filter=blob:none origin "$TINYASR_REV" \
    && git checkout -q FETCH_HEAD \
    && mkdir /models \
    && gunzip -c "models/$MODEL.tzf.gz" > /models/model.tzf \
    && gunzip -c models/silero_vad.onnx.gz > /models/silero_vad.onnx

# Nasze zmiany w silniku; budowa zatrzyma się tu, gdy nie pasują do nowszego TINYASR_REV
COPY patches ./patches
RUN cd vendor/tinyasr && git apply --verbose ../../patches/*.patch

COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --release --locked

# Etap 2: obraz dodatku (bashio i s6-overlay z obrazu bazowego Home Assistanta)
FROM ghcr.io/home-assistant/amd64-base-debian:bookworm
COPY --from=build /src/target/release/wyoming-tinyasr /usr/bin/wyoming-tinyasr
COPY --from=build /models /models
ENV MALLOC_ARENA_MAX=2
COPY run.sh /run.sh
RUN chmod a+x /run.sh
CMD ["/run.sh"]
