##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Netmaker"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Netmaker WireGuard mesh networking management UI."
  website "https://www.netmaker.io/"

  matches [
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']The management UI for Netmaker\. Netmaker makes networks\.["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /Please enable JavaScript to run <a\b[^<>]{0,500}href=['"]https:\/\/docs\.netmaker\.org['"][^<>]{0,500}>Netmaker\.<\/a>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=['"]authors['"])(?=[^<>]{0,500}\bcontent=['"]Dillon Carns, Alex Feiszli and Gravitl, inc\.['"])[^<>]{0,500}>/i },
  ]
end
