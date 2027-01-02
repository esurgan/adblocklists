# Title: MikroTik DShield Address List (drop-dshield)
# Source: DShield (SANS ISC) : https://feeds.dshield.org/block.txt
# Source Updated: 2027-01-02T03:15:53.816922
# Total Entries: 20
# Build Date: 02 January 2027 06:00:05 (EET)
# ===========================================
/ip firewall address-list
remove [find list="blacklist"]
add list="blacklist" address=45.148.10.0/24 comment="DShield"
add list="blacklist" address=64.62.197.0/24 comment="DShield"
add list="blacklist" address=65.49.1.0/24 comment="DShield"
add list="blacklist" address=66.132.159.0/24 comment="DShield"
add list="blacklist" address=66.132.172.0/24 comment="DShield"
add list="blacklist" address=66.132.195.0/24 comment="DShield"
add list="blacklist" address=77.239.124.0/24 comment="DShield"
add list="blacklist" address=85.155.15.0/24 comment="DShield"
add list="blacklist" address=85.217.149.0/24 comment="DShield"
add list="blacklist" address=91.196.152.0/24 comment="DShield"
add list="blacklist" address=91.230.168.0/24 comment="DShield"
add list="blacklist" address=91.231.89.0/24 comment="DShield"
add list="blacklist" address=147.185.132.0/24 comment="DShield"
add list="blacklist" address=151.243.11.0/24 comment="DShield"
add list="blacklist" address=167.94.145.0/24 comment="DShield"
add list="blacklist" address=185.242.226.0/24 comment="DShield"
add list="blacklist" address=193.163.125.0/24 comment="DShield"
add list="blacklist" address=199.165.159.0/24 comment="DShield"
add list="blacklist" address=205.210.31.0/24 comment="DShield"
add list="blacklist" address=216.25.90.0/24 comment="DShield"
:local newIds [find list="blacklist" comment="DShield"]
:if ([:len $newIds] > 0) do={
    remove [find list="drop-dshield" comment="DShield"]
    :foreach i in=$newIds do={ set $i list="drop-dshield" }
} else={
    :log error "[DShield] Staging list is empty, keeping old drop-dshield"
}
