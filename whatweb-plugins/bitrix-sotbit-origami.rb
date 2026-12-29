##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Sotbit-Origami"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sotbit: Origami e-commerce solution for 1C-Bitrix."
  website "https://www.sotbit.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/sotbit_origami|(?:js|css)\/sotbit\.origami)\//i },
  ]
end
