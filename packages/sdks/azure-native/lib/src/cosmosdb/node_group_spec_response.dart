// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for a node group.
class const NodeGroupSpecResponse({
  /// The disk storage size for the node group in GB. Example values: 128, 256, 512, 1024.
  final pulumi.Input<double?>? diskSizeGB,

  /// Whether high availability is enabled on the node group.
  final pulumi.Input<bool?>? enableHa,

  /// The node type deployed in the node group.
  final pulumi.Input<String?>? kind,

  /// The number of nodes in the node group.
  final pulumi.Input<int?>? nodeCount,

  /// The resource sku for the node group. This defines the size of CPU and memory that is provisioned for each node. Example values: 'M30', 'M40'.
  final pulumi.Input<String?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGB': ?diskSizeGB,
      'enableHa': ?enableHa,
      'kind': ?kind,
      'nodeCount': ?nodeCount,
      'sku': ?sku,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeNumber,
      ),
      enableHa: pulumi.decodeOptionalInput(map['enableHa'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
    );
  }
}
