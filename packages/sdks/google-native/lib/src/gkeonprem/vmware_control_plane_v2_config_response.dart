// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_ip_block_response.dart';

/// Specifies control plane V2 config.
class const VmwareControlPlaneV2ConfigResponse({
  /// Static IP addresses for the control plane nodes.
  required final pulumi.Input<VmwareIpBlockResponse> controlPlaneIpBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneIpBlock':
          pulumi.Input.mapInputValue<
            VmwareIpBlockResponse,
            Map<String, dynamic>
          >(controlPlaneIpBlock, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneIpBlock: pulumi.decodeObjectInput(
        map['controlPlaneIpBlock'],
        VmwareIpBlockResponse.fromMap,
      ),
    );
  }
}
