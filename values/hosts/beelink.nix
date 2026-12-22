{
  hosts.beelink = {
    targetHost = "root@beelink";
    links.wifi = {
      interface = "wlan0";
      network = "home-lan";
      ipv4 = ["198.51.100.230/24"];
      ipv6 = ["2001:db8:1::30/64"];
    };
    # The machine's fixed address on the home LAN (the deploy fallback).
    addresses.lan-fixed = {
      address = "2001:db8:f::30";
      network = "home-private";
    };
  };
}
