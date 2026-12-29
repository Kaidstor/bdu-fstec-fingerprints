##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "JasperReports-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "TIBCO Jaspersoft JasperReports Server web reporting and BI platform."
  website "https://community.jaspersoft.com/"

  matches [
    { :search => "headers[location]", :regexp => /^(?!(?:https?:)?\/\/)[^"'\s]*\/jasperserver(?:-pro)?\/(?:login\.html|flow\.html)/i },
    { :search => "body", :regexp => /<title>\s*(?:TIBCO\s+JasperReports\s+Server|Jaspersoft:\s*Login)[^<]*<\/title>/i },
    { :search => "body", :version => /"version"\s*:\s*"(\d+\.\d+(?:\.\d+)*)"[\s\S]{0,250}?"edition"\s*:\s*"(?:PRO|CE)"[\s\S]{0,250}?"build"\s*:\s*"\d{8}_\d{4}"/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/JasperReports\s+Server|Jaspersoft/i)

    if body.match?(/(?:href|src|action)=["'](?!(?:https?:)?\/\/)(?:\/jasperserver(?:-pro)?\/)?(?:optimized-scripts\/|j_spring_security_check|flow\.html\?_flowId=loginFlow)/i)
      [{ :name => "JasperReports Server" }]
    else
      []
    end
  end
end
