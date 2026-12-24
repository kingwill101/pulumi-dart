// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PodReadinessGate contains the reference to a pod condition
class const PodReadinessGatePatch({
  /// ConditionType refers to a condition in the pod's condition list with matching type.
  final pulumi.Input<String?>? conditionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'conditionType': ?conditionType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionType: pulumi.decodeOptionalInput(
        map['conditionType'],
        pulumi.decodeString,
      ),
    );
  }
}
