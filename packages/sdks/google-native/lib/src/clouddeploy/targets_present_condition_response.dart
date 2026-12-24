// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TargetsPresentCondition contains information on any Targets defined in the Delivery Pipeline that do not actually exist.
class const TargetsPresentConditionResponse({
  /// The list of Target names that do not exist. For example, `projects/{project_id}/locations/{location_name}/targets/{target_name}`.
  required final pulumi.Input<List<String>> missingTargets,

  /// True if there aren't any missing Targets.
  required final pulumi.Input<bool> status,

  /// Last time the condition was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'missingTargets': missingTargets,
      'status': status,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      missingTargets: pulumi.decodeInput(
        map['missingTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeBool),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
