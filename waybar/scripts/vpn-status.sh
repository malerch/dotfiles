#!/bin/bash
# ── vpn-status.sh ──────────────────────────────────────
# Description: Checks if VPN interface is active via IP range
# Usage: Called by Waybar `custom/vpn` every 5s
# Dependencies: ip, curl (optional, for country lookup)
# Output: Pango markup → [ФАНТОМ]: Country or KAPUTT
# Example: <span foreground='#fab387'>[ФАНТОМ]: Japan</span>
#          <span foreground='#bf616a'>[ФАНТОМ]: KAPUTT</span>
# ───────────────────────────────────────────────────────────

CACHE_FILE="/tmp/vpn_country_cache"
CACHE_TTL=300  # 5 minutes in seconds

get_cached_vpn() {
    if [[ ! -f "$CACHE_FILE" ]]; then
        return 1
    fi

    local cache_time=$(stat -f%m "$CACHE_FILE" 2>/dev/null || stat -c%Y "$CACHE_FILE" 2>/dev/null)
    local current_time=$(date +%s)
    local age=$((current_time - cache_time))

    if [[ $age -lt $CACHE_TTL ]]; then
        cat "$CACHE_FILE"
        return 0
    fi

    return 1
}

fetch_vpn() {
    # With timeout to prevent hanging
    if ip -o link show proton0 2>/dev/null | grep -q 'state UP'; then
        echo "PROTON"
    elif tailscale status --json | jq -e '.BackendState == "Running"' >/dev/null 2>&1; then
        echo "TAILSCALE"
    else
        echo "UIT"
    fi
}

if ip a | grep -q "100\."; then
    # VPN is active - try to get country
    vpn=$(get_cached_vpn)

    if [[ -z "$vpn" ]]; then
        # Cache miss, fetch from network
        vpn=$(fetch_vpn)
        [[ -z "$vpn" ]] && vpn="UNKNOWN"

        # Store in cache
        echo "$vpn" > "$CACHE_FILE"
    fi

    echo "<span foreground='#bf616a'>[ ""$vpn"" ]</span>"
else
    echo "<span foreground='#bf616a'>[ UIT ]</span>"
fi
