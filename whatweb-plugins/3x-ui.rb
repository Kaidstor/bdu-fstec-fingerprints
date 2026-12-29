##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "3x-ui"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "3x-ui Xray web management panel."
  website "https://github.com/MHSanaei/3x-ui"

  matches [
    { :search => "headers[set-cookie]", :regexp => /(?:^|[\s;,])3x-ui=/i },
    { :search => "body", :regexp => /<a-layout\s+id=["']app["']\s+v-cloak\s+:class=["']themeSwitcher\.currentTheme\s*\+\s*' login-app'["']>/i },
    { :search => "body", :version => /href=["'](?!(?:https?:)?\/\/)[^"']*assets\/ant-design-vue\/antd\.min\.css["'][\s\S]{0,600}?href=["'](?!(?:https?:)?\/\/)[^"']*assets\/css\/custom\.min\.css\?(\d+\.\d+\.\d+(?:-[a-z0-9.]+)?)["']/i },
  ]
end
