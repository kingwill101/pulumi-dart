// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of the partition key to be used for partitioning data into multiple partitions
class ContainerPartitionKeyResponse {
  /// Indicates the kind of algorithm used for partitioning
  final pulumi.Input<String?>? kind;

  /// List of paths using which data within the container can be partitioned
  final pulumi.Input<List<String>?>? paths;

  /// Creates a new [ContainerPartitionKeyResponse].
  /// [kind] Indicates the kind of algorithm used for partitioning
  /// [paths] List of paths using which data within the container can be partitioned
  new({pulumi.Input<String?>? kind, this.paths})
    : kind = kind ?? pulumi.Input.fromValue('Hash');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': ?kind, 'paths': ?paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
