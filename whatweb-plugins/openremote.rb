##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "OpenRemote"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "OpenRemote open-source IoT platform Manager web UI."
  website "https://openremote.io/"

  matches [
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']application-name["'])(?=[^<>]{0,500}\bcontent=["']OpenRemote["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']apple-mobile-web-app-title["'])(?=[^<>]{0,500}\bcontent=["']OpenRemote["'])[^<>]{0,500}>/i, :certainty => 90 },
  ]
end
