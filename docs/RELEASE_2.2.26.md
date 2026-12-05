# LiteFW 2.2.26

- Preserve multiple DHCP reservations for the same MAC across distinct IPv4 subnets, including multiple subnets on one interface.
- Support hostname-only records and exact reservation edits and deletes; reject ambiguous selectors, reserved dnsmasq names and conflicting mappings.
- Protect native reservation files with checked staging, atomic replacement, validation rollback and preservation of unmanaged lines.
- Match leases by exact reservation address or actual IPv4 subnet, and display them using the backend association.
- Export OTLP interface receive/transmit counters; retain uptime/load when link discovery fails and reject unsafe telemetry tokens and endpoint characters.
- Correct disabled Cloudflare DDNS status and portable IPv4 validation; include Chrony in the offline ISO.
- Expand regression coverage for DHCP data preservation, OTLP contract, malformed tokens and missing link statistics.

The native nftables backend is retained. This release does not automatically convert a legacy iptables firewall policy. Installation media is produced by the GitHub appliance workflow and tested through its offline installation and network acceptance gates.
