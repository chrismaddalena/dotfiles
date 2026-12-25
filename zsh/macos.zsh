# macOS-specific shell behavior.

alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
