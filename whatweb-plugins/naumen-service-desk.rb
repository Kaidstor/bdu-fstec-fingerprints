##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Naumen-Service-Desk"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Naumen Service Desk / Service Management Platform."
  website "https://www.naumen.ru/products/service_desk/"

  passive do
    body = @body.to_s
    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_sd_path =
      location.match?(/\/sd\/(?:operator|login)\b/i) ||
      url.match?(/\/sd\/(?:operator|login)\b/i) ||
      body.match?(/\/sd\/(?:operator|login)\b/i)
    return [] unless has_sd_path

    if body.match?(/Naumen\s+(?:Service\s+Desk|SMP)|\bru\.naumen\b|\.nocache\.js\b/i)
      [{ :name => "Naumen Service Desk", :certainty => 75 }]
    else
      []
    end
  end
end
