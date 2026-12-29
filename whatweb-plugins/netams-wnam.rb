##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "NETAMS-WNAM"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "NETAMS Wireless Network Access Manager (WNAM) captive portal and admin panel."
  website "https://netams.com/"

  matches [
    { :search => "body", :regexp => /<title>[^<]*Wireless Network Access Manager[^<]*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\b(?:WNAM|NETAMS)\b/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_wnam_path =
      location.match?(/\/wnam\//i) ||
      url.match?(/\/wnam\//i) ||
      body.match?(/(?:href|action|src)=["'](?!(?:https?:)?\/\/)[^"']*\/wnam\//i)
    has_cp_path = body.match?(/\/cp\/(?:mikrotik|cisco|huawei|ruckus|unifi)\b/i)

    if has_wnam_path || has_cp_path
      [{ :name => "NETAMS WNAM" }]
    else
      []
    end
  end
end
