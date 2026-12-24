// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a scaling mechanism for adding or removing named partitions of a stateless service. Partition names are in the format '0','1'...'N-1'.
class const AddRemoveIncrementalNamedPartitionScalingMechanismResponse({
  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'AddRemoveIncrementalNamedPartition'.
  required final pulumi.Input<String> kind,

  /// Maximum number of named partitions of the service.
  required final pulumi.Input<int> maxPartitionCount,

  /// Minimum number of named partitions of the service.
  required final pulumi.Input<int> minPartitionCount,

  /// The number of instances to add or remove during a scaling operation.
  required final pulumi.Input<int> scaleIncrement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'maxPartitionCount': maxPartitionCount,
      'minPartitionCount': minPartitionCount,
      'scaleIncrement': scaleIncrement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      maxPartitionCount: pulumi.decodeInput(
        map['maxPartitionCount'],
        pulumi.decodeInt,
      ),
      minPartitionCount: pulumi.decodeInput(
        map['minPartitionCount'],
        pulumi.decodeInt,
      ),
      scaleIncrement: pulumi.decodeInput(
        map['scaleIncrement'],
        pulumi.decodeInt,
      ),
    );
  }
}
