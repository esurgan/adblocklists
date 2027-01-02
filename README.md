# MikroTik adlists & IP blacklists collection

Automated, merged, and cleaned **DNS adlists** and **firewall IP blacklists** tailored for **MikroTik RouterOS**.

---

> ⚠️ **Note on custom rules:** 
> Since this project is primarily built for personal use, the **SEgA** custom local list may include additional domains, trackers, or specific resources that I decided to block for my own home networks.

---

## Optimization & Memory efficiency
To minimize RAM usage on MikroTik routers, all lists undergo strict preprocessing:
- **DNS adlists:** stripping comments and redundant formatting, filtering out empty/invalid entries, sorting and deduplicating unique domains in standard `0.0.0.0` hosts format.
- **IP blacklists:** validating IPv4 addresses/CIDRs, collapsing adjacent and overlapping subnets with Python `ipaddress`, deduplicating, and building atomic **Stage-Verify-Swap** `.rsc` scripts (staging into `blacklist` before moving to the live `drop-*` list).

> 💡 **Recommendation for low-resource devices:** If your MikroTik router has limited RAM, use the lighter **`SEgA_oisd_hosts`** for DNS adlists and avoid large IP lists like **`blocklist-all.rsc`** and **`cinsscore.rsc`**.

---

## Available DNS adlists

| File name | Description | Sources |
| --- | --- | --- |
| `SEgA_oisd_hosts` | Merged custom local blocklist and **OISD** domains<br>*(Recommended for weak devices)*. | Custom SEgA<br>[OISD](https://oisd.nl/) |
| `SEgA_HaGeZisMultiPROplus_hosts` | Merged custom local blocklist<br>and **HaGeZi Multi PRO++** domains. | Custom SEgA<br>[HaGeZi](https://github.com/hagezi/dns-blocklists) |
| `SEgA_osid_HaGeZisMultiPROplus_hosts` | Combined master list containing custom local entries,<br>**OISD**, and **HaGeZi Multi PRO++**. | Custom SEgA<br>[OISD](https://oisd.nl/)<br>[HaGeZi](https://github.com/hagezi/dns-blocklists) |

### SEgA custom local list highlights

- **Ads & Analytics & App & Service telemetry:** Google, Amazon, Meta, Twitter, Yahoo, Yandex, Viber, TikTok, Taboola, Rakuten, Malwarebytes, MEGA, Android TV, etc.
- **Device & OS telemetry:** Apple, Samsung, Xiaomi, Huawei, OnePlus, Realme, Microsoft.

> **Note:** This blocklist is dynamic and subject to future updates!

---

## Available IP blacklists (RouterOS `.rsc`)

All IP blacklists live in the `blacklist/` directory and include metadata headers (`Source Updated`, `Total Entries`, `Build Date`). During `/import`, entries are loaded into a temporary `blacklist` staging list, verified, and atomically moved to their target address-list.

| File name | Description | Size / RAM note |
| --- | --- | --- |
| `blacklist/spamhaus.rsc` | [Spamhaus DROP](https://www.spamhaus.org/) hijacked/malicious netblocks | Small (lightweight) |
| `blacklist/dshield.rsc` | [DShield (SANS ISC)](https://isc.sans.edu/) top attacking `/24` networks | Very small (lightweight) |
| `blacklist/feodo.rsc` | [Feodo Tracker (abuse.ch)](https://feodotracker.abuse.ch/) active botnet C2 servers | Very small (great for **outbound** filtering) |
| `blacklist/cinsscore.rsc` | [CINSscore (CI Army)](https://cinsscore.com/) known malicious IPs | Large (~15k+ IPs) |
| `blacklist/bruteforce-ssh.rsc` | [Blocklist.de](https://www.blocklist.de/) SSH brute-force attackers (`drop-bruteforce-ssh`) | Medium (~293 KB) |
| `blacklist/bruteforce.rsc` | [Blocklist.de](https://www.blocklist.de/) IPs reported for brute-force & attacks | Very large |


> ⚠️ **Important:** Import `.rsc` files **sequentially** (one at a time). Running multiple imports in parallel will cause them to overwrite the shared `blacklist` staging list before swapping.

---

## Direct raw links

### DNS Adlists

**SEgA + OISD:**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/SEgA_oisd_hosts
```

**SEgA + HaGeZi Multi PRO++:**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/SEgA_HaGeZisMultiPROplus_hosts
```

**SEgA + OISD + HaGeZi Multi PRO++:**

```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/SEgA_osid_HaGeZisMultiPROplus_hosts
```

## IP Blacklists (.rsc)

**Spamhaus DROP (drop-spamhaus):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/spamhaus.rsc
```

**DShield (drop-dshield):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/dshield.rsc
```

**Feodo Tracker (drop-feodo):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/feodo.rsc
```

**CINSscore (drop-cinsscore):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/cinsscore.rsc
```

**Blocklist.de SSH (drop-bruteforce-ssh):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/bruteforce-ssh.rsc
```

**Blocklist.de (drop-bruteforce):**
```text
https://raw.githubusercontent.com/esurgan/adblocklists/refs/heads/main/blacklist/blocklist.rsc
```
