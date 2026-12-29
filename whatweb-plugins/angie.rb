##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Angie"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Angie / Angie PRO web server and reverse proxy (NGINX fork)."
  website "https://angie.software/"

  matches [
    { :search => "headers[server]", :version => /^Angie(?:\s+PRO)?\/(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "headers[server]", :regexp => /^Angie(?:\s+PRO)?$/i, :certainty => 75 },
    { :search => "body", :version => /<hr>\s*<center>Angie(?:\s+PRO)?\/(\d+\.\d+(?:\.\d+)*)<\/center>/i },
  ]
end
