// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceFieldSelector represents container resources (cpu, memory) and their output format
class const ResourceFieldSelectorPatch({
  /// Container name: required for volumes, optional for env vars
  final pulumi.Input<String?>? containerName,

  /// Specifies the output format of the exposed resources, defaults to "1"
  final pulumi.Input<String?>? divisor,

  /// Required: resource to select
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'divisor': ?divisor,
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      divisor: pulumi.decodeOptionalInput(map['divisor'], pulumi.decodeString),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
