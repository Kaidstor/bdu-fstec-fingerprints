##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "FUDforum"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "FUDforum open-source PHP bulletin board software."
  website "https://fudforum.org/"

  matches [
    { :search => "body", :version => /Powered by:\s*FUDforum\s+(\d+\.\d+(?:\.\d+)*)\./i },
    { :search => "body", :regexp => /<a\b[^<>]{0,500}\bhref=["']https?:\/\/fudforum\.org\/?["'][^<>]{0,500}>FUDforum Bulletin Board Software<\/a>/i },
  ]
end
