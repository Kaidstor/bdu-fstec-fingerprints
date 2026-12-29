##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "BARS-Web-Svody"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "BARS.Web-Svody budget reporting web platform (BARS Group)."
  website "https://bars.group/"

  # Note: RIA 1.x reports 1.0.x.x which is a different generation than 3.x BDU ranges;
  # emit version only for major >= 2 while still detecting RIA 1.x as presence.
  matches [
    { :search => "body", :regexp => /<title>[^<]*БАРС\.Web-Своды[^<]*<\/title>/i },
    { :search => "body", :version => /RIA\.ScriptLoaderMask\s*=\s*['"][^'"]*\/static\/application\/\{0\}\?v=([2-9]\d*\.\d+\.\d+\.\d+)['"]/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/RIA\.(?:ScriptLoaderMask|AppSettings)/i)

    if body.match?(/RIA\.ScriptLoaderMask\s*=\s*['"][^'"]*\/static\/application\/\{0\}\?v=\d+\.\d+\.\d+\.\d+['"]/i) ||
       (body.match?(/RIA\.AppSettings\s*=\s*\{[^}]{0,250}"InstanceReady"\s*:[^}]{0,250}"ExpertiseVersion"\s*:/i) &&
        body.match?(/new\s+RIA\.Security\.LoginWindow\(\)/i))
      [{ :name => "BARS.Web-Svody RIA" }]
    else
      []
    end
  end
end
