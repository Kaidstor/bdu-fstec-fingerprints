##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Nightingale"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Nightingale (n9e) open-source monitoring and alerting platform."
  website "https://github.com/ccfos/nightingale"

  matches [
    { :search => "body", :regexp => /aria-label=["']Loading Nightingale["']/i },
    { :search => "body", :version => /"version"\s*:\s*"v?(\d+\.\d+\.\d+)(?:-[^"]*)?"[\s\S]{0,120}?"github_veri?si?on"\s*:/i },
  ]
end
