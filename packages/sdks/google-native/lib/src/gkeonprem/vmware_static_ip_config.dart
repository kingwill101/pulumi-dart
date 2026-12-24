// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_ip_block.dart';

/// Represents the network configuration required for the VMware user clusters with Static IP configurations.
class const VmwareStaticIpConfig({
  /// Represents the configuration values for static IP allocation to nodes.
  final pulumi.Input<List<VmwareIpBlock>?>? ipBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipBlocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareIpBlock>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<VmwareIpBlock, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeOptionalInput(
        map['ipBlocks'],
        (value) => pulumi.decodeObjectList(value, VmwareIpBlock.fromMap),
      ),
    );
  }
}
