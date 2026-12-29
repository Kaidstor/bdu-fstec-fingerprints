##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Pulse-Connect-Secure"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Pulse / Ivanti Connect Secure SSL VPN gateway."
  website "https://www.ivanti.com/products/connect-secure-vpn"

  matches [
    { :search => "headers[location]", :regexp => /\/dana-na\/auth\/(?:url_[^\/]+\/)?welcome\.cgi/i },
    { :search => "body", :regexp => /\/dana-na\/css\/ds_[a-f0-9]+\.(?:css|js)/i },
    { :search => "body", :regexp => /<title>\s*Ivanti Connect Secure\s*<\/title>|by Pulse Secure, LLC\./i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\/dana-na\//i)

    if body.match?(/Pulse Secure|Ivanti Connect Secure/i)
      [{ :name => "Pulse / Ivanti Connect Secure" }]
    else
      []
    end
  end
end
