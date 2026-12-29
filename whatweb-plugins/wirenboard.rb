##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "WirenBoard"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Wiren Board controller web UI (wb-mqtt-homeui)."
  website "https://wirenboard.com/"

  matches [
    { :search => "body", :regexp => /<title>\s*Wiren Board Web UI\s*<\/title>/i },
    { :search => "body", :regexp => /\bng-app=["']realHomeuiApp["']/i },
  ]
end
