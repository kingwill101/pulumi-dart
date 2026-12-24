// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a scaling mechanism for adding or removing instances of stateless service partition.
class const PartitionInstanceCountScaleMechanismResponse({
  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'ScalePartitionInstanceCount'.
  required final pulumi.Input<String> kind,

  /// Maximum number of instances of the partition.
  required final pulumi.Input<int> maxInstanceCount,

  /// Minimum number of instances of the partition.
  required final pulumi.Input<int> minInstanceCount,

  /// The number of instances to add or remove during a scaling operation.
  required final pulumi.Input<int> scaleIncrement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'maxInstanceCount': maxInstanceCount,
      'minInstanceCount': minInstanceCount,
      'scaleIncrement': scaleIncrement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      maxInstanceCount: pulumi.decodeInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      scaleIncrement: pulumi.decodeInput(
        map['scaleIncrement'],
        pulumi.decodeInt,
      ),
    );
  }
}
