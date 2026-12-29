##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Vzljot-SP"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Vzljot SP metering and dispatching web platform."
  website "https://vzljot.ru/"

  matches [
    { :search => "body", :regexp => /<title>\s*Взл[её]т\s+СП\d*\s+Web\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/vzljot\.ru|\/Content\/Images\/carusel\//i)

    has_header_props = body.match?(/var\s+props\s*=\s*\{[\s\S]{0,250}header\s*:\s*\{[\s\S]{0,180}link\s*:\s*['"]https?:\/\/(?:www\.)?vzljot\.ru['"]/i)
    has_bundle =
      body.match?(/<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/js\/components\/dist\/main\.css["']/i) &&
      body.match?(/<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/JS\/components\/dist\/main\.js(?:\?\d+)?["']/i)

    if has_header_props || has_bundle
      [{ :name => "Vzljot SP Web" }]
    else
      []
    end
  end
end
