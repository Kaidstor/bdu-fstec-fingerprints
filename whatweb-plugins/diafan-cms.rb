##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "DIAFAN.CMS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "DIAFAN.CMS commercial Russian PHP CMS."
  website "https://www.diafan.ru/"

  matches [
    { :search => "body", :version => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["']DIAFAN\.CMS\s+(\d+\.\d+(?:\.\d+)*)[^"']*["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["']DIAFAN\.CMS\b[^"']*["'])[^<>]{0,500}>/i },
  ]
end
