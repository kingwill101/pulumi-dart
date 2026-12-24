// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PodFailurePolicyOnPodConditionsPattern describes a pattern for matching an actual pod condition type.
class const PodFailurePolicyOnPodConditionsPatternPatch({
  /// Specifies the required Pod condition status. To match a pod condition it is required that the specified status equals the pod condition status. Defaults to True.
  final pulumi.Input<String?>? status,

  /// Specifies the required Pod condition type. To match a pod condition it is required that specified type equals the pod condition type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
