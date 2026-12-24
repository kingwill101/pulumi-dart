// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineConditionTargetsPresentCondition({
  /// The list of Target names that are missing. For example, projects/{project_id}/locations/{location_name}/targets/{target_name}.
  final pulumi.Input<List<String>?>? missingTargets,

  /// True if there aren't any missing Targets.
  final pulumi.Input<bool?>? status,

  /// Output only. Most recent time at which the pipeline was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'missingTargets': ?missingTargets,
      'status': ?status,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      missingTargets: pulumi.decodeOptionalInput(
        map['missingTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeBool),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
