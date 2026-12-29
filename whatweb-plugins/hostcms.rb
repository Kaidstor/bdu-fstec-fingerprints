##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "HostCMS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "HostCMS commercial Russian PHP CMS."
  website "https://www.hostcms.ru/"

  # Note: trailing integers in X-Powered-By: HostCMS <n1> <n2> <n3> are license hashes, not versions.
  matches [
    { :search => "headers[x-powered-by]", :regexp => /^HostCMS(?:\s+-?\d+\s+-?\d+\s+-?\d+)?\s*$/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/hostcmsfiles\//i, :certainty => 75 },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\bHostCMS\b[^"']*["'])[^<>]{0,500}>/i },
  ]
end
