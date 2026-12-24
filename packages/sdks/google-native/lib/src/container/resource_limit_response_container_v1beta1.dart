// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about amount of some resource in the cluster. For memory, value should be in GB.
class const ResourceLimitResponseContainerV1beta1({
  /// Maximum amount of the resource in the cluster.
  required final pulumi.Input<String> maximum,

  /// Minimum amount of the resource in the cluster.
  required final pulumi.Input<String> minimum,

  /// Resource name "cpu", "memory" or gpu-specific string.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximum': maximum,
      'minimum': minimum,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeString),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
