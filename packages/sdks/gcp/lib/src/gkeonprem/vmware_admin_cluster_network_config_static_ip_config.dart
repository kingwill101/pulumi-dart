// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_network_config_static_ip_config_ip_block.dart';

class const VmwareAdminClusterNetworkConfigStaticIpConfig({
  /// Represents the configuration values for static IP allocation to nodes.
  /// Structure is documented below.
  final pulumi.Input<
    List<VmwareAdminClusterNetworkConfigStaticIpConfigIpBlock>?
  >?
  ipBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipBlocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareAdminClusterNetworkConfigStaticIpConfigIpBlock>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareAdminClusterNetworkConfigStaticIpConfigIpBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeOptionalInput(
        map['ipBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          VmwareAdminClusterNetworkConfigStaticIpConfigIpBlock.fromMap,
        ),
      ),
    );
  }
}
