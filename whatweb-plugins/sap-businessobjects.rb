##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "SAP-BusinessObjects"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "SAP BusinessObjects Business Intelligence (BI) Platform (BI Launch Pad / CMC)."
  website "https://help.sap.com/docs/SAP_BUSINESSOBJECTS_BUSINESS_INTELLIGENCE_PLATFORM"

  matches [
    { :search => "headers[location]", :regexp => /^(?!(?:https?:)?\/\/)\/BOE\/(?:BI|CMC|portal)(?:\/|$)/i },
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)(?:\.\/|\/)?BOE\/(?:BI|CMC|portal)\//i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/BI launch pad/i)

    if body.match?(/<title>\s*BI launch pad\s*<\/title>/i) && body.match?(/\/BOE\//i)
      [{ :name => "SAP BusinessObjects BI Launch Pad" }]
    else
      []
    end
  end
end
