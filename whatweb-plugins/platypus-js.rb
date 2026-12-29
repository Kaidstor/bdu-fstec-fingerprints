##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Platypus-js"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Platypus.js Java EE / JavaScript RAD web platform."
  website "https://platypus-platform.ru/"

  matches [
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bsrc=["'][^"']*\bpwc\/pwc\.nocache\.js(?:\?[^"']*)?["']/i, :certainty => 75 },
  ]
end
