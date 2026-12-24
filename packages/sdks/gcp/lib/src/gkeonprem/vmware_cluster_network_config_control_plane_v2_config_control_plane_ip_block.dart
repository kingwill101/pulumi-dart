// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_network_config_control_plane_v2_config_control_plane_ip_block_ip.dart';

class const VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlock({
  /// The network gateway used by the VMware User Cluster.
  final pulumi.Input<String?>? gateway,

  /// The node's network configurations used by the VMware User Cluster.
  /// Structure is documented below.
  final pulumi.Input<
    List<VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlockIp>?
  >?
  ips,

  /// The netmask used by the VMware User Cluster.
  final pulumi.Input<String?>? netmask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': ?gateway,
      'ips':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlockIp
            >,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlockIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'netmask': ?netmask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlockIp
              .fromMap,
        ),
      ),
      netmask: pulumi.decodeOptionalInput(map['netmask'], pulumi.decodeString),
    );
  }
}
