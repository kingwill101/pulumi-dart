// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_stage_target.dart';

class const GetPlanStage({
  required final pulumi.Input<int> durationInMinutes,
  required final pulumi.Input<List<GetPlanStageTarget>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationInMinutes': durationInMinutes,
      'targets':
          pulumi.Input.mapInputValue<
            List<GetPlanStageTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanStageTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationInMinutes: pulumi.decodeInput(
        map['durationInMinutes'],
        pulumi.decodeInt,
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, GetPlanStageTarget.fromMap),
      ),
    );
  }
}
