##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Yealink-Meeting-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Yealink Meeting Server on-premise video conferencing web portal."
  website "https://www.yealink.com/"

  matches [
    { :search => "body", :regexp => /<title>[^<]*Yealink Meeting Server[^<]*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\bYealink\b/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s
    has_route =
      body.match?(/\/meeting\/join\//i) ||
      location.match?(/\/meeting\/join\//i) ||
      url.match?(/\/meeting\/join\//i)

    if has_route
      [{ :name => "Yealink Meeting Server" }]
    else
      []
    end
  end
end
