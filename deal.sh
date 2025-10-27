#!/bin/bash

# === CONFIGURATION ===
BOT_TOKEN="7634611031:AAGb6wRAh4u7pMJSZ-WBMtnOAjitalC6HK4"
CHAT_ID="8484674667"
URL="https://www.myntra.com/gold-coin?rawQuery=gold%20coin"
UA="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36"

# === CHECK PAGE ===
if curl -s -L -A "$UA" "$URL" | grep -q "BLINKDEAL"; then
    MESSAGE="🔥 Blink Deal is LIVE on Myntra Gold Coin! Check now: $URL"

    # Send Telegram message and capture HTTP status
    STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X POST "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage" \
        -d "chat_id=${CHAT_ID}" \
        -d "text=${MESSAGE}")

    echo "$(date): Deal found, Telegram status: ${STATUS}"

else
    echo "$(date): No Blink Deal active."
fi
