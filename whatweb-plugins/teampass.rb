##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "TeamPass"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "TeamPass collaborative password manager web application."
  website "https://teampass.net/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/teampass/i)

    if (m = body.match(/assets\/(?:css\/teampass\.css|js\/teampass-websocket\.js)\?v=(\d+\.\d+(?:\.\d+)*)/i))
      [{ :version => m[1] }]
    elsif body.match?(/assets\/(?:css\/teampass\.css|js\/teampass-websocket\.js)/i) ||
          (body.match?(/<title>[^<]*\bTeampass\b[^<]*<\/title>/i) &&
           body.match?(/teampass\.net|id=["']login["']/i))
      [{ :name => "TeamPass" }]
    else
      []
    end
  end
end
