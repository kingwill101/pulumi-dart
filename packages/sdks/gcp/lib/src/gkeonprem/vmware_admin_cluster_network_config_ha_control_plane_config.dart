// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_network_config_ha_control_plane_config_control_plane_ip_block.dart';

class const VmwareAdminClusterNetworkConfigHaControlPlaneConfig({
  /// Static IP addresses for the control plane nodes.
  /// Structure is documented below.
  final pulumi.Input<
    VmwareAdminClusterNetworkConfigHaControlPlaneConfigControlPlaneIpBlock?
  >?
  controlPlaneIpBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneIpBlock':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAdminClusterNetworkConfigHaControlPlaneConfigControlPlaneIpBlock,
            Map<String, dynamic>
          >(controlPlaneIpBlock, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneIpBlock: pulumi.decodeOptionalObjectInput(
        map['controlPlaneIpBlock'],
        VmwareAdminClusterNetworkConfigHaControlPlaneConfigControlPlaneIpBlock
            .fromMap,
      ),
    );
  }
}
