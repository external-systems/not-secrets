{
  hosts.ghost = {
    targetHost = "root@ghost";
    links.wifi = {
      interface = "wlan0";
      network = "home-lan";
      ipv4 = ["198.51.100.252/24"];
      ipv6 = ["2001:db8:1::14/64"];
    };
    # The machine's fixed address on the home LAN (the deploy fallback).
    addresses.lan-fixed = {
      address = "2001:db8:f::14";
      network = "home-private";
    };
  };
}
