# 2026-12-15 12:42:13 by RouterOS 7.17.2
# software id = T03C-UA70
#
# model = RB941-2nD
# serial number = 93710A5BDCBB
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip firewall layer7-protocol
add name=ui regexp="^.+ui.ac.id.*\$"
/ip pool
add name=dhcp_pool0 ranges=172.16.10.2-172.16.10.126
/ip dhcp-server
add address-pool=dhcp_pool0 interface=ether2 name=dhcp1
/ip address
add address=172.16.10.1/25 interface=ether2 network=172.16.10.0
/ip dhcp-client
add interface=ether1
/ip dhcp-server network
add address=172.16.10.0/25 gateway=172.16.10.1
/ip dns
set allow-remote-requests=yes
/ip firewall address-list
add address=202.124.205.29 list=ipb
add address=147.136.187.0 list=shopee
/ip firewall filter
add action=drop chain=forward dst-address-list=ipb dst-port=80,443 protocol=\
    tcp
add action=drop chain=forward content=wikipedia.org dst-address=\
    103.102.166.224 dst-port=80,443 protocol=tcp
add action=drop chain=forward content=wattpad.com dst-port=80,443 protocol=\
    tcp src-address=172.10.16.2
add action=drop chain=forward dst-port=80,443 layer7-protocol=ui protocol=tcp
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/system clock
set time-zone-name=Asia/Jakarta
/system identity
set name="router-project-Rava Pradipta wardana"
/system note
set show-at-login=no