// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_ip_block.dart';

/// Specifies control plane V2 config.
class const VmwareControlPlaneV2Config({
  /// Static IP addresses for the control plane nodes.
  final pulumi.Input<VmwareIpBlock?>? controlPlaneIpBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneIpBlock':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareIpBlock,
            Map<String, dynamic>
          >(controlPlaneIpBlock, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneIpBlock: pulumi.decodeOptionalObjectInput(
        map['controlPlaneIpBlock'],
        VmwareIpBlock.fromMap,
      ),
    );
  }
}
