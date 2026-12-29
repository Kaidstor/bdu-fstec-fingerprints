##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Megaplan"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Megaplan CRM web platform."
  website "https://megaplan.ru/"

  matches [
    { :search => "body", :version => /window\.megaplanStaticHostUri\s*=\s*["'][^"']*\/r(\d{4}\.\d+\.\d+)["']/i },
    { :search => "body", :version => /<link\b[^<>]{0,500}\bhref=["'](?:(?:https?:)?\/\/(?:[a-z0-9.-]*\.)?megaplan\.ru|(?!(?:https?:)?\/\/)[^"']*)\/r(\d{4}\.\d+\.\d+)\/favicon\.ico["']/i },
    { :search => "body", :regexp => /window\.megaplan_spa\s*=\s*true\b/i },
    { :search => "body", :regexp => /window\.MegaplanSPAPromise\b|webpackChunkmegaplan_front\b/i },
    { :search => "body", :regexp => /\/SdfCommon\/Tracker\/redirectWithProductTrack\.html\?redirectUrl=\/BumsCommon\/ErrorNoAuth\//i },
  ]
end
