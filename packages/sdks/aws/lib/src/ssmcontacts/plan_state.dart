// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_stage.dart';

/// Input properties used for looking up and filtering Plan resources.
class const PlanState({
  /// The ARN of the contact or escalation plan.
  final pulumi.Input<String?>? contactId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more configuration blocks for specifying a list of stages that the escalation plan or engagement plan uses to engage contacts and contact methods. See Stage below for more details.
  final pulumi.Input<List<PlanStage>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': ?contactId,
      'region': ?region,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) => pulumi.Input.encodeList<PlanStage, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeOptionalInput(
        map['contactId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, PlanStage.fromMap),
      ),
    );
  }
}
