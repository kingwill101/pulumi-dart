// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_network_config_static_ip_config_ip_block_ip.dart';

class const VMwareClusterNetworkConfigStaticIpConfigIpBlock({
  /// The network gateway used by the VMware User Cluster.
  required final pulumi.Input<String> gateway,

  /// The node's network configurations used by the VMware User Cluster.
  /// Structure is documented below.
  required final pulumi.Input<
    List<VMwareClusterNetworkConfigStaticIpConfigIpBlockIp>
  >
  ips,

  /// The netmask used by the VMware User Cluster.
  required final pulumi.Input<String> netmask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': gateway,
      'ips':
          pulumi.Input.mapInputValue<
            List<VMwareClusterNetworkConfigStaticIpConfigIpBlockIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterNetworkConfigStaticIpConfigIpBlockIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'netmask': netmask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeInput(map['gateway'], pulumi.decodeString),
      ips: pulumi.decodeInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterNetworkConfigStaticIpConfigIpBlockIp.fromMap,
        ),
      ),
      netmask: pulumi.decodeInput(map['netmask'], pulumi.decodeString),
    );
  }
}
