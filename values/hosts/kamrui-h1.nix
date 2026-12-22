{
  hosts.kamrui-h1 = {
    targetHost = "root@kamrui-h1";
    links.wifi = {
      interface = "wlan0";
      network = "home-lan";
      ipv4 = ["198.51.100.250/24"];
      ipv6 = ["2001:db8:1::50/64"];
    };
    # The machine's fixed address on the home LAN (the deploy fallback).
    addresses.lan-fixed = {
      address = "2001:db8:f::50";
      network = "home-private";
    };
  };
}
