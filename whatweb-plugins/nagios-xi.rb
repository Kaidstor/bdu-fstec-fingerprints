##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Nagios-XI"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Nagios XI enterprise IT infrastructure monitoring platform."
  website "https://www.nagios.com/products/nagios-xi/"

  matches [
    { :search => "headers[location]", :regexp => /\/nagiosxi\/(?:login\.php|includes\/)/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/nagiosxi\/includes\//i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Nagios XI/i)

    if (body.match?(/<title>[^<]*\bNagios XI\b[^<]*<\/title>/i) &&
        body.match?(/\bname=["']nsp["']|\/nagiosxi\/|Nagios Enterprises/i)) ||
       (body.match?(/\balt=["']Nagios XI["']/i) && body.match?(/\/nagiosxi\//i))
      [{ :name => "Nagios XI" }]
    else
      []
    end
  end
end
