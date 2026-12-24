// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_network_config_static_ip_config_ip_block_ip.dart';

class const VmwareAdminClusterNetworkConfigStaticIpConfigIpBlock({
  /// The network gateway used by the VMware Admin Cluster.
  required final pulumi.Input<String> gateway,

  /// The node's network configurations used by the VMware Admin Cluster.
  /// Structure is documented below.
  required final pulumi.Input<
    List<VmwareAdminClusterNetworkConfigStaticIpConfigIpBlockIp>
  >
  ips,

  /// The netmask used by the VMware Admin Cluster.
  required final pulumi.Input<String> netmask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': gateway,
      'ips':
          pulumi.Input.mapInputValue<
            List<VmwareAdminClusterNetworkConfigStaticIpConfigIpBlockIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareAdminClusterNetworkConfigStaticIpConfigIpBlockIp,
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
          VmwareAdminClusterNetworkConfigStaticIpConfigIpBlockIp.fromMap,
        ),
      ),
      netmask: pulumi.decodeInput(map['netmask'], pulumi.decodeString),
    );
  }
}
