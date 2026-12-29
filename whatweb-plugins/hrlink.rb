##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "HRlink"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "HRlink KEDO HR document management web platform."
  website "https://hr-link.ru/"

  matches [
    { :search => "headers[content-security-policy]", :regexp => /frame-ancestors\s+[^;\r\n]*\*\.hr-link\.ru\s+\*\.hrlk\.ru/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/HRlink/i)

    if body.match?(/<title>\s*HRlink\s*<\/title>[\s\S]{0,600}?--branding--app-main-color:/i)
      [{ :name => "HRlink KEDO" }]
    else
      []
    end
  end
end
