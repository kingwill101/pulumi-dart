// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterClusterAutoscalingResourceLimit({
  /// Maximum amount of the resource in the cluster.
  required final pulumi.Input<int> maximum,

  /// Minimum amount of the resource in the cluster.
  required final pulumi.Input<int> minimum,

  /// The type of the resource. For example, cpu and memory. See the guide to using Node Auto-Provisioning for a list of types.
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
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
      minimum: pulumi.decodeInput(map['minimum'], pulumi.decodeInt),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
