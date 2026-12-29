##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Nginx-VTS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "nginx-module-vts virtual host traffic status monitor."
  website "https://github.com/vozlt/nginx-module-vts"

  matches [
    { :search => "body", :version => /"moduleVersion"\s*:\s*"v?(\d+\.\d+(?:\.\d+)*)"\s*,\s*"nginxVersion"\s*:\s*"\d+\.\d+/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/nginx vhost traffic status monitor|vtsStatusURI/i)

    if body.match?(/<title>\s*nginx vhost traffic status monitor\s*<\/title>/i) &&
       body.match?(/\bvar\s+vtsStatusURI\b|https:\/\/github\.com\/vozlt\/nginx-module-vts/i)
      [{ :name => "Nginx VTS dashboard" }]
    else
      []
    end
  end
end
