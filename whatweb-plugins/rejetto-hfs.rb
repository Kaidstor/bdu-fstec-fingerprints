##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Rejetto-HFS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Rejetto HTTP File Server (HFS 2.x and 3.x)."
  website "https://www.rejetto.com/hfs/"

  matches [
    { :search => "headers[server]", :version => /^HFS[ \t]+(\d+\.\d+[a-z0-9._-]*)/i },
    { :search => "headers[set-cookie]", :regexp => /\bHFS_SID_?=/i },
    { :search => "body", :version => /\bHFS\s*=\s*\{"VERSION"\s*:\s*"(\d+\.\d+(?:\.\d+)?[a-z0-9._-]*)"\s*,\s*"API_VERSION"\s*:/i },
    { :search => "body", :regexp => /<a\b[^<>]{0,500}\bhref=["']https?:\/\/(?:www\.)?rejetto\.com\/hfs\/?["'][^<>]{0,500}>\s*(?:HFS|HttpFileServer)\b/i },
  ]
end
