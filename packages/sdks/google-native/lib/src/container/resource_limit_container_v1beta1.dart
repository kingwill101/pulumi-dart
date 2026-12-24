// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about amount of some resource in the cluster. For memory, value should be in GB.
class const ResourceLimitContainerV1beta1({
  /// Maximum amount of the resource in the cluster.
  final pulumi.Input<String?>? maximum,

  /// Minimum amount of the resource in the cluster.
  final pulumi.Input<String?>? minimum,

  /// Resource name "cpu", "memory" or gpu-specific string.
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximum': ?maximum,
      'minimum': ?minimum,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeOptionalInput(map['maximum'], pulumi.decodeString),
      minimum: pulumi.decodeOptionalInput(map['minimum'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
