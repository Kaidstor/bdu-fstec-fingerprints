##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Vinteo-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Vinteo Server on-premise video conferencing platform."
  website "https://vinteo.com/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/\bVinteo\b/i)

    if body.match?(/\/api\/v1\/(?:auth\/jwt|version)\b|\/swagger-ui\//i)
      [{ :name => "Vinteo Server" }]
    else
      []
    end
  end
end
