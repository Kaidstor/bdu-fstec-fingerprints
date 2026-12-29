##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "BILLmanager"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "ISPsystem BILLmanager hosting billing and automation panel."
  website "https://www.ispsystem.com/software/billmanager"

  matches [
    { :search => "headers[set-cookie]", :regexp => /\bbillmgr(?:ses|lang)5=/i },
    { :search => "headers[location]", :regexp => /\/billmgr\?(?:[^"'\s>]*&)?func=logon\b/i, :certainty => 75 },
    { :search => "body", :regexp => /(?:href|action)=["'](?!(?:https?:)?\/\/)[^"']*\/billmgr\?(?:[^"'\s>]*&)?func=logon\b/i, :certainty => 75 },
  ]
end
