##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Sonatype-Nexus"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sonatype Nexus Repository Manager."
  website "https://www.sonatype.com/products/sonatype-nexus-repository"

  matches [
    { :search => "headers[server]", :version => /^Nexus\/(\d+\.\d+\.\d+(?:-\d+)?)(?:[ \t]+\((?:OSS|PRO|COMMUNITY)\))?/i },
    { :search => "headers[x-siesta-faultid]", :regexp => /^[0-9a-f-]+$/i },
    { :search => "headers[set-cookie]", :regexp => /\b(?:NXSESSIONID|NX-ANTI-CSRF-TOKEN)=/i },
    { :search => "body", :version => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/static\/rapture\/[^"'\s>]*\?_v=(\d+\.\d+\.\d+(?:-\d+)?)&_e=(?:OSS|PRO|COMMUNITY)/i },
    { :search => "body", :regexp => /<title>\s*Sonatype Nexus Repository\s*<\/title>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']Sonatype Nexus Repository["'])[^<>]{0,500}>/i },
  ]
end
