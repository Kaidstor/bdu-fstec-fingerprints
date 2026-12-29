##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "GitFlic"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "GitFlic self-hosted Git repository hosting and CI/CD platform."
  website "https://gitflic.ru/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/GitFlic/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_title = body.match?(/<title>[^<]*\bGitFlic\b[^<]*<\/title>/i)
    has_routes =
      body.match?(/\/auth\/signin|\/rest-api(?:\/|["'])/i) ||
      location.match?(/\/auth\/signin/i) ||
      url.match?(/\/auth\/signin/i)

    if (has_title && has_routes) || (location.match?(/\/auth\/signin/i) && body.match?(/\bGitFlic\b/i))
      [{ :name => "GitFlic" }]
    else
      []
    end
  end
end
