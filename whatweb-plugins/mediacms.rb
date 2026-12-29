##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "MediaCMS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "MediaCMS open-source video and media CMS."
  website "https://mediacms.io/"

  matches [
    { :search => "body", :version => /MediaCMS\.site\s*=\s*\{[\s\S]{0,600}?\bversion\s*:\s*['"](\d+\.\d+(?:\.\d+)*)['"]/i },
    { :search => "body", :regexp => /MediaCMS\[mediacms\]\[theme\]\[mode\]/i },
    { :search => "body", :regexp => /window\.MediaCMS\s*=\s*MediaCMS\s*;/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/MediaCMS/i)

    if body.match?(/MediaCMS\.site\s*=\s*\{[\s\S]{0,600}?id\s*:\s*['"]mediacms['"]/i)
      [{ :name => "MediaCMS site config" }]
    else
      []
    end
  end
end
