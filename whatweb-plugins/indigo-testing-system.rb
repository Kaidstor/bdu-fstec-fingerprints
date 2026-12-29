##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "INDIGO-Testing-System"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "INDIGO electronic testing web platform (Indigo Software Technologies)."
  website "https://indigotech.ru/"

  matches [
    { :search => "headers[server]", :regexp => /^INDIGO System WebServer$/i },
    { :search => "body", :version => /<!--\s*Система тестирования INDIGO\s+v?(\d+\.\d+(?:\.\d+)*),\s*(?:©|&copy;)\s*Indigo Software Technologies,\s*https?:\/\/indigotech\.ru\/?\s*-->/i },
    { :search => "body", :regexp => /id=["']MainPage-TabsContainer-TabControl-AuthRegTabs-IndigoSitePanel["']/i, :certainty => 90 },
  ]
end
