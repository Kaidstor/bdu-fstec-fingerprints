##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Password-Pusher"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Password Pusher self-hosted secret sharing web application (Apnotic)."
  website "https://pwpush.com/"

  matches [
    { :search => "headers[set-cookie]", :regexp => /\b_PasswordPusher_session=/i },
    { :search => "body", :version => /https:\/\/(?:www\.)?apnotic\.com[^>]{0,200}>Apnotic<\/a>\s*(?:&middot;|·)\s*v(\d+\.\d+\.\d+)/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/PasswordPusher|pwpush\.com/i)

    has_repo_or_docs = body.match?(/https:\/\/(?:github\.com\/pglombardo\/PasswordPusher|docs\.pwpush\.com)/i)
    has_app_context =
      body.match?(/<title>[^<]*Password\s*Pusher[^<]*<\/title>/i) ||
      body.match?(/<form\b[^<>]{0,500}\baction=["'](?!(?:https?:)?\/\/)[^"']*\/p(?:\b|["'?\/])/i) ||
      body.match?(/https:\/\/(?:www\.)?apnotic\.com/i)

    if has_repo_or_docs && has_app_context
      [{ :name => "Password Pusher" }]
    else
      []
    end
  end
end
