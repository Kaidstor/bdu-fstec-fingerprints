##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "AutoGRAPH-Web"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "AutoGRAPH Web GLONASS/GPS fleet monitoring platform (Technokom)."
  website "https://www.tk-chel.ru/"

  matches [
    { :search => "body", :version => /"title"\s*:\s*"AutoGRAPH API"[\s\S]{0,200}?"version"\s*:\s*"(20\d{2}\.\d+(?:\.\d+)*)"/i },
    { :search => "body", :regexp => /\/ServiceJSON\/(?:Login|GetVersion|Ping|EnumSchemas)\b/i },
    { :search => "body", :regexp => /<title>[^<]*AutoGRAPH\.WEB[^<]*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/AutoGRAPH/i)

    location = @headers["location"].to_s
    has_brand = body.match?(/\bAutoGRAPH\.WEB\b/i) || body.match?(/\bAutoGRAPH\b/)
    has_route =
      body.match?(/\/ServiceAPI\/v1\/swagger\.json|\/ServiceJSON\/|\/AutoGRAPH\//i) ||
      location.match?(/\/ServiceJSON\/|\/AutoGRAPH\//i)

    if has_brand && has_route
      [{ :name => "AutoGRAPH Web" }]
    else
      []
    end
  end
end
