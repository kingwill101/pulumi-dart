// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkloadPolicyConfig is the configuration of workload policy for autopilot clusters.
class const WorkloadPolicyConfigResponseContainerV1beta1({
  /// If true, workloads can use NET_ADMIN capability.
  required final pulumi.Input<bool> allowNetAdmin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowNetAdmin': allowNetAdmin};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNetAdmin: pulumi.decodeInput(
        map['allowNetAdmin'],
        pulumi.decodeBool,
      ),
    );
  }
}
