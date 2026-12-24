// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of the partition key to be used for partitioning data into multiple partitions
class ContainerPartitionKeyGremlinResourceGremlinGraphResponse {
  /// Indicates the kind of algorithm used for partitioning. For MultiHash, multiple partition keys (upto three maximum) are supported for container create
  final pulumi.Input<String?>? kind;

  /// List of paths using which data within the container can be partitioned
  final pulumi.Input<List<String>?>? paths;

  /// Indicates if the container is using a system generated partition key
  final pulumi.Input<bool> systemKey;

  /// Indicates the version of the partition key definition
  final pulumi.Input<int?>? version;

  /// Creates a new [ContainerPartitionKeyGremlinResourceGremlinGraphResponse].
  /// [kind] Indicates the kind of algorithm used for partitioning. For MultiHash, multiple partition keys (upto three maximum) are supported for container create
  /// [paths] List of paths using which data within the container can be partitioned
  /// [systemKey] Indicates if the container is using a system generated partition key
  /// [version] Indicates the version of the partition key definition
  new({
    pulumi.Input<String?>? kind,
    this.paths,
    required this.systemKey,
    this.version,
  }) : kind = kind ?? pulumi.Input.fromValue('Hash');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'paths': ?paths,
      'systemKey': systemKey,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemKey: pulumi.decodeInput(map['systemKey'], pulumi.decodeBool),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
