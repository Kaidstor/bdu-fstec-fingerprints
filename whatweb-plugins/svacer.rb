##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Svacer"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "ISP RAS Svace Static Analysis History Server (Svacer) web UI."
  website "https://svace.pages.ispras.ru/"

  matches [
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']Svace History Server Web UI["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<title>\s*Connecting to Svace Server\s*<\/title>/i },
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/api\/auth_init\.js["']/i },
    { :search => "body", :regexp => /document\.(?:svacerAuthHeader|xSvacerUUID)\s*=\s*["']/i },
  ]
end
