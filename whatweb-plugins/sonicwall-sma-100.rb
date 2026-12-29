##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "SonicWall-SMA-100"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "SonicWall Secure Mobile Access (SMA) 100 Series SSL-VPN Virtual Office."
  website "https://www.sonicwall.com/products/remote-access/"

  matches [
    { :search => "headers[server]", :regexp => /^SonicWALL SSL-?VPN Web Server\.?$/i },
  ]

  passive do
    body = @body.to_s
    location = @headers["location"].to_s
    return [] unless body.match?(/Virtual Office|SonicWall/i) || location.match?(/\/cgi-bin\/welcome/i)

    has_virtual_office =
      body.match?(/<title>\s*Virtual Office\s*<\/title>/i) &&
      body.match?(/SonicWall|\/cgi-bin\/userLogin|\/cgi-bin\/welcome/i)
    has_redirect_and_brand =
      location.match?(/^(?!(?:https?:)?\/\/)\/cgi-bin\/welcome(?:\/|$)/i) &&
      body.match?(/SonicWall|Virtual Office/i)

    if has_virtual_office || has_redirect_and_brand
      [{ :name => "SonicWall SMA 100 Virtual Office" }]
    else
      []
    end
  end
end
