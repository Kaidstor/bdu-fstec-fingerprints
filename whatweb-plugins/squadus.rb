##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Squadus"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "MyOffice Squadus corporate messenger and digital workspace."
  website "https://myoffice.ru/products/squadus/"

  matches [
    { :search => "body", :version => /"squadus"\s*:\s*"[^"]+"[\s\S]{0,200}?"release"\s*:\s*"(\d+\.\d+(?:\.\d+)*)"/i },
    { :search => "body", :version => /"release"\s*:\s*"(\d+\.\d+(?:\.\d+)*)"[\s\S]{0,200}?"squadus"\s*:\s*"[^"]+"/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/__meteor_runtime_config__/i)

    if body.match?(/\b(?:Squadus|MySquadus|МойСквадус)\b/i)
      [{ :name => "Squadus Meteor workspace" }]
    else
      []
    end
  end
end
