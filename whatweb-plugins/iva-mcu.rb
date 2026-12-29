##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "IVA-MCU"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "IVA MCU corporate video conferencing server."
  website "https://iva.ru/"

  matches [
    { :search => "body", :regexp => /"domain"\s*:\s*\{[^}]{0,300}"fullName"\s*:\s*"(?:IVCS|IVA\s+MCU)"/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\b(?:IVA\s+MCU|IVA\s+Connect|IVCS)\b/i)

    if body.match?(/\/api\/rest\/public\/system\/info|\/api\/rs\/|\/doc\/api\/rest\.html/i)
      [{ :name => "IVA MCU" }]
    else
      []
    end
  end
end
