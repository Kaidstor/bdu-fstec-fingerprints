##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "GitBucket"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "GitBucket Scala-based self-hosted Git platform."
  website "https://gitbucket.github.io/"

  matches [
    { :search => "body", :regexp => /<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)[^"']*\/assets\/common\/css\/gitbucket\.css(?:\?\d{14})?["']/i },
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)[^"']*\/assets\/common\/js\/gitbucket\.js(?:\?\d{14})?["']/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bproperty=["']og:image["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\/assets\/common\/images\/gitbucket_ogp\.png["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<span\s+class=["']header-title strong["']>GitBucket<\/span>/i },
  ]
end
