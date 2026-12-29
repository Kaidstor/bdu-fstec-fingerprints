##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Apache-Pinot"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Apache Pinot real-time distributed OLAP datastore web controller UI."
  website "https://pinot.apache.org/"

  matches [
    { :search => "body", :regexp => /<title>\s*Apache Pinot\s*<\/title>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']Pinot Controller UI["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /Please enable JavaScript to use Apache Pinot UI/i },
    { :search => "body", :version => /"pinot-(?:controller|broker|server|all|core|common)"\s*:\s*"(\d+\.\d+\.\d+(?:-[a-z0-9.]+)?)"/i },
  ]
end
