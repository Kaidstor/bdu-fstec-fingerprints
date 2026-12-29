##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Foresight-Analytics-Platform"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Foresight Analytics Platform BI web application."
  website "https://fsight.ru/"

  matches [
    { :search => "body", :regexp => /\bPPService\.axd\b/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.include?("PP.js")

    if body.match?(/<script\b[^<>]{0,500}\bsrc=["'][^"']*build\/PP\.js(?:\?[^"']*)?["']/i) &&
       body.match?(/\bPP\.(?:App|Metabase)\b/)
      [{ :name => "Foresight Web Client" }]
    else
      []
    end
  end
end
