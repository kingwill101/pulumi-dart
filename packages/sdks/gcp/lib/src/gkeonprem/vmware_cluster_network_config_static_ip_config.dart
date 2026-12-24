// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_network_config_static_ip_config_ip_block.dart';

class const VMwareClusterNetworkConfigStaticIpConfig({
  /// Represents the configuration values for static IP allocation to nodes.
  /// Structure is documented below.
  required final pulumi.Input<
    List<VMwareClusterNetworkConfigStaticIpConfigIpBlock>
  >
  ipBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipBlocks':
          pulumi.Input.mapInputValue<
            List<VMwareClusterNetworkConfigStaticIpConfigIpBlock>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterNetworkConfigStaticIpConfigIpBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeInput(
        map['ipBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterNetworkConfigStaticIpConfigIpBlock.fromMap,
        ),
      ),
    );
  }
}
