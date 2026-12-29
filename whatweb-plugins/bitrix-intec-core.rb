##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Intec-Core"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Intec.Core module for INTEC.Universe on 1C-Bitrix."
  website "https://intecweb.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:resources|js|css)\/intec\.core\//i },
  ]
end
