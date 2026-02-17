# parsingsites.sh — Hostname Extraction + DNS Resolving (OSINT Helper)

`parsingsites.sh` is a small Bash script that downloads a target webpage, extracts hostnames found in `href` links, and optionally resolves those hosts using DNS lookup.

This is useful as a lightweight **OSINT/recon helper** for collecting domains referenced by a public page (e.g., external services, CDNs, embedded resources, redirects, partner links).

---

## ⚠️ Disclaimer

This tool is intended for **educational and legitimate purposes only**.

- Use only on websites you own, administer, or have explicit permission to analyze.
- The script reads **publicly available HTML** and performs **standard DNS resolution**.
- The author is not responsible for misuse.

---

## ✅ What it does

1. Downloads the provided URL using `wget`
2. Parses `index.html` and extracts hostnames from `href` attributes
3. Deduplicates and saves results into a temporary list
4. Resolves each hostname using the `host` command
5. Optionally saves both the raw list and resolved results into a log file

---

## 📦 Requirements

- bash
- wget
- grep, cut, sort (coreutils)
- `host` (usually provided by `dnsutils` on Debian/Ubuntu)

### Install (Debian/Ubuntu)
```
sudo apt update
sudo apt install wget dnsutils
```
### 🚀 Usage
```
chmod +x parsingsites.sh
./parsingsites.sh www.google.com
```
### The script will:

1. Print extracted hosts
2. Resolve them
3. Ask if you want to save a log file (y/n)

### 📂 Files
parsingsites.sh — main script

### Temporary files created during run (auto-removed):
index.html
lista
lista1
lista_<URL>
