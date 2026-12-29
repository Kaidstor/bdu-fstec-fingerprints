##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Sotbit-B2B"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sotbit: B2B Cabinet (sotbit.b2bcabinet) 1C-Bitrix B2B portal solution."
  website "https://sotbit.ru/"

  # Note: template directory suffix b2bcabinet_vX.Y is a template branch, not exact module patch version.
  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/b2bcabinet_v\d+(?:\.\d+)*|(?:js|css)\/sotbit\.b2bcabinet)\//i },
  ]
end
