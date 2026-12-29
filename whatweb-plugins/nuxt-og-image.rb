##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Nuxt-OG-Image"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Nuxt OG Image module (nuxt-og-image)."
  website "https://nuxtseo.com/og-image"

  passive do
    body = @body.to_s
    return [] unless body.match?(/\/__og-image__\/|\/_og\/(?:[dsr]\/|r\.png)/i)

    has_og_meta = body.match?(/<meta\b(?=[^<>]{0,500}\b(?:property|name)=["'](?:og:image|twitter:image)["'])(?=[^<>]{0,500}\bcontent=["'][^"'\s>]+(?:\/__og-image__\/|\/_og\/(?:[dsr]\/|r\.png)))[^<>]{0,500}>/i)
    has_nuxt =
      body.match?(/(?:href|src)=["'](?!(?:https?:)?\/\/)[^"'\s>]*\/_nuxt\//i) ||
      body.match?(/\bid=["']__nuxt["']|__NUXT__/i)

    if has_og_meta && has_nuxt
      [{ :name => "Nuxt OG Image" }]
    else
      []
    end
  end
end
