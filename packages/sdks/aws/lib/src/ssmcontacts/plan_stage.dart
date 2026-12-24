// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_stage_target.dart';

class const PlanStage({
  /// The time to wait until beginning the next stage. The duration can only be set to 0 if a target is specified.
  required final pulumi.Input<int> durationInMinutes,

  /// One or more configuration blocks for specifying the contacts or contact methods that the escalation plan or engagement plan is engaging. See Target below for more details.
  final pulumi.Input<List<PlanStageTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationInMinutes': durationInMinutes,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanStageTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<PlanStageTarget, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationInMinutes: pulumi.decodeInput(
        map['durationInMinutes'],
        pulumi.decodeInt,
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, PlanStageTarget.fromMap),
      ),
    );
  }
}
