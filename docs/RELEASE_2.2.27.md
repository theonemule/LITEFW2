# LiteFW 2.2.27

- Enable the existing ACPI power-button service in newly installed appliances so a VM hypervisor can request a graceful shutdown.
- Order initial LAN-only web listener generation after interface networking has restored the persisted LAN roles and addresses.
- Preserve the native nftables backend and 2.2.26 DHCP behavior.

The changes target appliance installation media. Existing installed guests that need the same correction must enable acpid and add the networking ordering dependency in their installed OpenRC configuration; the runtime tarball alone does not recreate the appliance overlay. No production firewall configuration is migrated or deployed by the ISO workflow.
