##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Fortinet-FortiSIEM"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Fortinet FortiSIEM web management console."
  website "https://www.fortinet.com/products/siem/fortisiem"

  matches [
    { :search => "headers[location]", :regexp => /^(?!(?:https?:)?\/\/)[^"'\s]*\/phoenix\/login\.html\b/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/loginToFlexDiv/i)

    if body.match?(/<title>\s*Login\s*<\/title>/i)
      [{ :name => "FortiSIEM login page" }]
    else
      []
    end
  end
end
