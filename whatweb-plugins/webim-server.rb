##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Webim-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Webim on-premise omnichannel chat server (excludes external SaaS widget embeds)."
  website "https://webim.ru/"

  # Do NOT match external SaaS widget scripts hosted on *.webim.ru.
  passive do
    body = @body.to_s
    return [] unless body.match?(/\bWebim\b/i)

    has_same_origin_button = body.match?(/\bsrc\s*=\s*["'](?!(?:https?:)?\/\/)[^"']*\/js\/button\.js(?:[?"'])/i)
    has_same_origin_routes = body.match?(/["'](?!(?:https?:)?\/\/)[^"']*\/(?:l\/v\/(?:init|m\/init|poll|track)|ws\/v\/delta)\b/i)
    has_operator_login =
      body.match?(/<title>[^<]*\bWebim\b[^<]*<\/title>/i) &&
      body.match?(/action=["'](?!(?:https?:)?\/\/)[^"']*\/(?:webim\/)?operator\/login/i)

    if has_same_origin_button || has_same_origin_routes || has_operator_login
      [{ :name => "Webim On-Premise Server" }]
    else
      []
    end
  end
end
