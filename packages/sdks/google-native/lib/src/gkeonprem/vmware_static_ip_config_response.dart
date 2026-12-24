// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_ip_block_response.dart';

/// Represents the network configuration required for the VMware user clusters with Static IP configurations.
class const VmwareStaticIpConfigResponse({
  /// Represents the configuration values for static IP allocation to nodes.
  required final pulumi.Input<List<VmwareIpBlockResponse>> ipBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipBlocks':
          pulumi.Input.mapInputValue<
            List<VmwareIpBlockResponse>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareIpBlockResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeInput(
        map['ipBlocks'],
        (value) =>
            pulumi.decodeObjectList(value, VmwareIpBlockResponse.fromMap),
      ),
    );
  }
}
