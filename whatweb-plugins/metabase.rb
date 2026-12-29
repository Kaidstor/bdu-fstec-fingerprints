##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Metabase"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Metabase open-source and enterprise business intelligence platform."
  website "https://www.metabase.com/"

  matches [
    { :search => "headers[x-metabase-version]", :version => /^v?(\d+\.\d+\.\d+(?:\.\d+)?)$/i },
    { :search => "headers[set-cookie]", :regexp => /\bmetabase\.DEVICE=/i },
    { :search => "body", :version => /<script\b(?=[^<>]{0,500}\bid=["']_metabaseBootstrap["'])[^<>]{0,500}>[^<]{0,16000}?"version"\s*:\s*\{[^}]{0,300}?"tag"\s*:\s*"v?(\d+\.\d+\.\d+(?:\.\d+)?)"/i },
    { :search => "body", :regexp => /<script\b(?=[^<>]{0,500}\btype=["']application\/json["'])(?=[^<>]{0,500}\bid=["']_metabaseBootstrap["'])[^<>]{0,500}>/i },
  ]
end
