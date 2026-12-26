# Title: MikroTik Feodo Tracker Address List (drop-feodo)
# Source: Feodo Tracker (abuse.ch) : https://feodotracker.abuse.ch/downloads/ipblocklist.txt
# Source Updated: 2026-03-04 14:28:39 UTC                        #
# Total Entries: 5
# Build Date: 26 December 2026 06:00:08 (EET)
# ===========================================
/ip firewall address-list
remove [find list="blacklist"]
add list="blacklist" address=27.133.154.218/32 comment="FeodoTracker"
add list="blacklist" address=34.204.119.63/32 comment="FeodoTracker"
add list="blacklist" address=50.16.16.211/32 comment="FeodoTracker"
add list="blacklist" address=162.243.103.246/32 comment="FeodoTracker"
add list="blacklist" address=178.62.3.223/32 comment="FeodoTracker"
:local newIds [find list="blacklist" comment="FeodoTracker"]
:if ([:len $newIds] > 0) do={
    remove [find list="drop-feodo" comment="FeodoTracker"]
    :foreach i in=$newIds do={ set $i list="drop-feodo" }
} else={
    :log error "[FeodoTracker] Staging list is empty, keeping old drop-feodo"
}
