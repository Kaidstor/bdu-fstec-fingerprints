##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "PRO32-Connect"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "PRO32 Connect / Joint / Getscreen.me Self-Hosted remote access web console."
  website "https://pro32connect.ru/"

  matches [
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/visor\/js\/fileapi-ts\d+[a-z]{2}[0-9a-f]+\.js["']/i },
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bid=["']language-runtime-chunk["'][^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/dash2\/main\/js\/runtime\.[a-z]{2}-ts\d+[a-z]{2}[0-9a-f]+\.js["']/i },
    { :search => "body", :regexp => /data-slot=["']dwc["'][\s\S]{0,80}?data-param-slot-name=["']dashboard-header["']/i, :certainty => 90 },
  ]
end
