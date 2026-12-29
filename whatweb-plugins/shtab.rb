##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Shtab"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Shtab project and task management web application."
  website "https://shtab.app/"

  matches [
    { :search => "body", :regexp => /<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/favicons\/Favicon_shtab\.ico(?:\?[^"']*)?["']/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']Веб-приложение и личный кабинет Shtab\.?["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<title>\s*Shtab\s*[—–-]\s*Личный кабинет\s*<\/title>/i, :certainty => 90 },
  ]
end
