##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix24"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Bitrix24 On-Premise corporate portal (1C-Bitrix)."
  website "https://www.bitrix24.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/templates\/bitrix24\//i },
    { :search => "body", :regexp => /\/(?:bitrix|local)\/js\/(?:bitrix24|intranet)\//i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.include?("BX.Bitrix24")

    if body.match?(/\bBX\.Bitrix24\b/) && body.match?(/\/bitrix\/|bitrix_sessid/i)
      [{ :name => "BX.Bitrix24" }]
    else
      []
    end
  end
end
