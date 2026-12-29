##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "YouGile"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "YouGile self-hosted project and task management server."
  website "https://yougile.com/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/\bYouGile\b/i)

    location = @headers["location"].to_s
    if body.match?(/\/api-v2(?:\/|#\/)/i) || location.match?(/\/api-v2(?:\/|#\/)/i)
      [{ :name => "YouGile" }]
    else
      []
    end
  end
end
