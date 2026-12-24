// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_network_config_control_plane_v2_config_control_plane_ip_block.dart';

class const VMwareClusterNetworkConfigControlPlaneV2Config({
  /// Static IP addresses for the control plane nodes.
  final pulumi.Input<
    VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlock?
  >?
  controlPlaneIpBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneIpBlock':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlock,
            Map<String, dynamic>
          >(controlPlaneIpBlock, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneIpBlock: pulumi.decodeOptionalObjectInput(
        map['controlPlaneIpBlock'],
        VMwareClusterNetworkConfigControlPlaneV2ConfigControlPlaneIpBlock
            .fromMap,
      ),
    );
  }
}
