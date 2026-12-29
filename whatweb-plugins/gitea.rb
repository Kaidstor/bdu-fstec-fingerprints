##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Gitea"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Gitea self-hosted Git service (excludes Forgejo fork)."
  website "https://about.gitea.com/"

  passive do
    body = @body.to_s
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\bi_like_gitea=/i) || body.match?(/gitea/i)
    return [] if body.match?(/Powered by Forgejo|forgejo\.org/i)

    if (m = body.match(/Powered by Gitea<\/a>\s*<span>\s*Version:\s*(?:<a\b[^<>]{0,200}>)?(\d+\.\d+(?:\.\d+)*(?:-[0-9a-zA-Z.]+)?)/i)) ||
       (m = body.match(/Powered by\s+Gitea\s+Version:\s*(\d+\.\d+(?:\.\d+)*(?:-[0-9a-zA-Z.]+)?)/i)) ||
       (m = body.match(/(?:href|src)=["'](?!(?:https?:)?\/\/)[^"'\s>]*theme-gitea-auto\.css\?v=(\d+\.\d+(?:\.\d+)*)/i))
      [{ :version => m[1] }]
    elsif cookies.match?(/\bi_like_gitea=/i) ||
          body.match?(/<meta\b(?=[^<>]{0,500}\bname=["']keywords["'])(?=[^<>]{0,500}\bcontent=["']go,git,self-hosted,gitea["'])[^<>]{0,500}>/i) ||
          body.match?(/<a\b[^<>]{0,200}href=["']https?:\/\/(?:about\.gitea\.com|gitea\.io)\/?["'][^<>]{0,200}>[^<]*Powered by Gitea[^<]*<\/a>/i)
      [{ :name => "Gitea" }]
    else
      []
    end
  end
end
