// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigBootDisk({
  /// Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd
  required final pulumi.Input<String> diskType,

  /// Configured IOPs provisioning. Only valid with disk type hyperdisk-balanced.
  required final pulumi.Input<int> provisionedIops,

  /// Configured throughput provisioning. Only valid with disk type hyperdisk-balanced.
  required final pulumi.Input<int> provisionedThroughput,

  /// Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB.
  required final pulumi.Input<int> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskType': diskType,
      'provisionedIops': provisionedIops,
      'provisionedThroughput': provisionedThroughput,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      provisionedIops: pulumi.decodeInput(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      provisionedThroughput: pulumi.decodeInput(
        map['provisionedThroughput'],
        pulumi.decodeInt,
      ),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
