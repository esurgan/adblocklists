# Title: MikroTik DShield Address List (drop-dshield)
# Source: DShield (SANS ISC) : https://feeds.dshield.org/block.txt
# Source Updated: 2026-12-26T03:00:52.171625
# Total Entries: 20
# Build Date: 26 December 2026 06:00:05 (EET)
# ===========================================
/ip firewall address-list
remove [find list="blacklist"]
add list="blacklist" address=45.156.128.0/24 comment="DShield"
add list="blacklist" address=66.132.159.0/24 comment="DShield"
add list="blacklist" address=66.132.172.0/24 comment="DShield"
add list="blacklist" address=66.132.186.0/24 comment="DShield"
add list="blacklist" address=66.132.195.0/24 comment="DShield"
add list="blacklist" address=69.5.169.0/24 comment="DShield"
add list="blacklist" address=85.217.140.0/24 comment="DShield"
add list="blacklist" address=91.196.152.0/24 comment="DShield"
add list="blacklist" address=91.230.168.0/24 comment="DShield"
add list="blacklist" address=147.185.132.0/24 comment="DShield"
add list="blacklist" address=151.243.11.0/24 comment="DShield"
add list="blacklist" address=172.110.223.0/24 comment="DShield"
add list="blacklist" address=185.242.226.0/24 comment="DShield"
add list="blacklist" address=193.47.62.0/24 comment="DShield"
add list="blacklist" address=193.163.125.0/24 comment="DShield"
add list="blacklist" address=195.182.16.0/24 comment="DShield"
add list="blacklist" address=198.235.24.0/24 comment="DShield"
add list="blacklist" address=199.165.159.0/24 comment="DShield"
add list="blacklist" address=205.210.31.0/24 comment="DShield"
add list="blacklist" address=216.180.246.0/24 comment="DShield"
:local newIds [find list="blacklist" comment="DShield"]
:if ([:len $newIds] > 0) do={
    remove [find list="drop-dshield" comment="DShield"]
    :foreach i in=$newIds do={ set $i list="drop-dshield" }
} else={
    :log error "[DShield] Staging list is empty, keeping old drop-dshield"
}
