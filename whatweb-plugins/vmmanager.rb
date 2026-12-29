##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "VMmanager"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "ISPsystem VMmanager 6 virtualization management panel."
  website "https://www.ispsystem.com/software/vmmanager"

  matches [
    { :search => "body", :regexp => /<title>\s*VMmanager(?:\s*6)?\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.include?("/vm/v3/")

    cookies = @headers["set-cookie"].to_s
    if body.match?(/\/auth\/v4\/public\/token|\bVMmanager\b/i) || cookies.match?(/\bses6=/i)
      [{ :name => "VMmanager 6" }]
    else
      []
    end
  end
end
