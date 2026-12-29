##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "VestaCP"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Vesta Control Panel open-source web hosting control panel."
  website "https://vestacp.com/"

  matches [
    { :search => "body", :regexp => /<img\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/images\/vesta_logo\.png["'][^<>]{0,500}\balt=["']Vesta Control Panel["']/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/FTP_USER_PREFIX|vst-input/i)

    has_title_and_global =
      body.match?(/<title>Vesta\s*-[^<]{1,40}<\/title>/i) &&
      body.match?(/GLOBAL\.FTP_USER_PREFIX\s*=/i)
    has_login_form =
      body.match?(/<form\b[^<>]{0,500}\baction=["'](?!(?:https?:)?\/\/)\/login\/["'][\s\S]{0,800}?\bname=["']user["'][^<>]{0,500}\bclass=["']vst-input["']/i)

    if has_title_and_global || has_login_form
      [{ :name => "VestaCP login panel", :certainty => 90 }]
    else
      []
    end
  end
end
