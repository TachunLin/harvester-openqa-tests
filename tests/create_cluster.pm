use Mojo::Base "basetest";
use testapi;
use Time::HiRes 'sleep';

sub run {
    # wait for bootloader to appear
    # with a timeout explicitly lower than the default because
    # the bootloader screen will timeout itself
    # assert_screen "bootloader", 15;

    assert_screen "confirm_hardware_check_150", 90;

    # select to accept Hardware checks
    send_key "ret";

    ## Page: Choose installation mode page
    assert_screen "choose_install_mode_150";
 
    # select Create Harvester cluster
    send_key "ret"; 

    # Page Configure Password
    assert_screen "change_password";

    type_string "passwd"; #Enter value in the password field
    send_key "ret"; #Click enter 

    type_string "passwd"; #Enter value in the confirm password field
    send_key "ret"; #Click enter to proceed

    assert_screen "choose_install_disk_uefi_180";

    send_key "ret"; #Click "enter" on the Choose installation disk

    send_key "ret"; #Click "enter" on the Use the Persistence size

    send_key "ret"; #Click "enter" to proceed to next screen

    # Page - Configure Network
    assert_screen "configure_network_1100";

    send_key "tab"; #Click tab in Management NIC field
    sleep 3;
    send_key "spc"; #Click space to select Management NIC field

    send_key "ret"; #Click "enter" to select the Management NIC

    send_key "ret"; #Click enter to select the VLAN ID

    send_key "ret"; #Click enter on Bond Mode field

    send_key "ret"; #Click enter use the IPv4 Method

    send_key "ret"; #Click enter use the Network type

    sleep 10;

    # Configure cluster network

    assert_screen "configure_cluster_network_1100";

    send_key "ret"; #Click enter to input Pod CIDR

    send_key "ret"; #Click enter to input Service CIDR

    send_key "ret"; #Click enter to input Cluster DNS IP

    # Page Configure hostname

    assert_screen "configure_hostname_150";

    type_string "n1-create"; #Enter value in Cluster token field

    send_key "ret"; #Click "enter" to enter hostname

    # Configure DNS Servers Page #

    sleep 5;
    assert_screen "configure_dns_150";
    send_key "ret"; #Click enter on DNS Servers field and procced to next page

    # Configure VIP Page #

    sleep 5;
    assert_screen "configure_vip_dhcp_150", 60;
    send_key "ret"; #Click enter on MAC Address
    send_key "ret"; #Click enter on VIP mode field
    
    #assert_screen "dhcp_vip_assigned_150";
    sleep 10;
    assert_screen "dhcp_vip_assigned_170";

    send_key "ret"; #Click enter on VIP field to proceed to next page


    # Configure Cluster token #

    assert_screen "configure_cluster_token_empty_150";

    type_string "harvester"; #Enter value in Cluster token field

    assert_screen "configure_cluster_token_harvester_150";

    send_key "ret"; #Click enter on Cluster token field and procced to next page


    # Page Configure Password
    #assert_screen "configure_password_150";

    #type_string "passwd"; #Enter value in the password field
    #send_key "ret"; #Click enter 

    #type_string "passwd"; #Enter value in the confirm password field
    #send_key "ret"; #Click enter to proceed 

    # Optional: Configure NTP Servers page#
    assert_screen "configure_ntp_server_150";
    send_key "ret"; #Click enter on NTP Servers field and procced to next page

    # Optional: Configure proxy page#
    assert_screen "configure_proxy_150";
    send_key "ret"; #Click enter on Proxy address field and procced to next page

    # Optional: import SSH keys page#
    assert_screen "import_ssh_keys_180";
    send_key "ret"; #Click enter on Http URL field and procced to next page

    # Optional: remote Harvester config page#
    assert_screen "remote_harvester_config_150";
    send_key "ret"; #Click enter on Http URL field and procced to next page

    # Confirm installation options page#
    assert_screen "create_confirm_install_option_161";
    send_key "ret"; #Click enter on Yes field and ready to install harvester


    # Confirm start the console setting progress
    assert_screen "console_config_ongoing_150", 900;


    # Confirm can successfully install Harvester
    assert_screen "console_install_success_150", 900;


}

sub test_flags {
    return {fatal => 1};
}

1;
