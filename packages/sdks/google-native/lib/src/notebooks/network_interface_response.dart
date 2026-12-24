// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a network interface resource attached to a VM.
class const NetworkInterfaceResponse({
  /// Optional. The name of the VPC that this VM instance is in. Format: `projects/{project_id}/global/networks/{network_id}`
  required final pulumi.Input<String> network,

  /// Optional. The type of vNIC to be used on this interface. This may be gVNIC or VirtioNet.
  required final pulumi.Input<String> nicType,

  /// Optional. The name of the subnet that this VM instance is in. Format: `projects/{project_id}/regions/{region}/subnetworks/{subnetwork_id}`
  required final pulumi.Input<String> subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': network,
      'nicType': nicType,
      'subnet': subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nicType: pulumi.decodeInput(map['nicType'], pulumi.decodeString),
      subnet: pulumi.decodeInput(map['subnet'], pulumi.decodeString),
    );
  }
}
