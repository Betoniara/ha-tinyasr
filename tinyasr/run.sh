#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

PORT=10300
OPTIONS=/data/options.json

# słowa do faworyzowania, jedno w linii
jq -r '.phrases[]? // empty' "$OPTIONS" > /tmp/phrases.txt

args=(
    --model /models/model.tzf
    --vad /models/silero_vad.onnx
    --listen "0.0.0.0:${PORT}"
    --language "$(bashio::config 'language')"
    --threads "$(bashio::config 'threads')"
    --beam "$(bashio::config 'beam')"
    --phrases /tmp/phrases.txt
)
if bashio::config.true 'debug'; then
    args+=(--debug)
fi

# gdy serwer zacznie słuchać, zgłoś go Home Assistantowi (wykrywanie Wyoming)
(
    until bash -c ": > /dev/tcp/127.0.0.1/${PORT}" 2>/dev/null; do sleep 1; done
    config=$(bashio::var.json uri "tcp://$(hostname):${PORT}")
    if bashio::discovery "wyoming" "${config}" > /dev/null; then
        bashio::log.info "Wysłano dane wykrywania do Home Assistanta."
    else
        bashio::log.error "Nie udało się wysłać danych wykrywania do Home Assistanta."
    fi
) &

bashio::log.info "Uruchamiam TinyASR ($(wc -l < /tmp/phrases.txt) fraz)..."
exec /usr/bin/wyoming-tinyasr "${args[@]}"
