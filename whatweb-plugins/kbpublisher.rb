##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "KBPublisher"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "KBPublisher knowledge base and documentation software."
  website "https://www.kbpublisher.com/"

  matches [
    { :search => "body", :regexp => /Powered\s+by\s+(?:<a\b[^<>]{0,500}>)?\s*KBPublisher\b/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\bKBPublisher\b[^"']*["'])[^<>]{0,500}>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/EntryID=/i)

    if body.match?(/index\.php\?View=entry&(?:amp;)?EntryID=\d+/i) &&
       body.match?(/client\/(?:skin|images)\//i)
      [{ :name => "KBPublisher entry layout", :certainty => 75 }]
    else
      []
    end
  end
end
