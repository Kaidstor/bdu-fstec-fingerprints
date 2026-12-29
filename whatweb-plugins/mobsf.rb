##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "MobSF"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Mobile Security Framework (MobSF) web application."
  website "https://opensecurity.in/"

  matches [
    { :search => "body", :version => /<p\s+class=["']home-version["']>\s*Mobile Security Framework\s*-\s*MobSF\s+v?(\d+\.\d+(?:\.\d+)*)\s*<\/p>/i },
    { :search => "body", :version => /Mobile Security Framework\s*-\s*MobSF\s*\|[\s\S]{0,300}?opensecurity\.in[\s\S]{0,200}?<b>Version<\/b>\s*v?(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "body", :regexp => /<title>\s*Mobile Security Framework\s*-\s*MobSF\s*<\/title>/i },
    { :search => "body", :regexp => /<img\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)[^"']*\/img\/mobsf_icon\.png["'][^<>]{0,500}\balt=["']MobSF["']/i },
  ]
end
