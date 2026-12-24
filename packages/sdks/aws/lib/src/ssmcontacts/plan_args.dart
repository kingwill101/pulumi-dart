// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_stage.dart';

/// {@template pulumi_ssmcontacts_plan_plan_args_doc}
/// The set of arguments for Plan.
/// {@endtemplate}
/// {@macro pulumi_ssmcontacts_plan_plan_args_doc}
class const PlanArgs({
  /// The ARN of the contact or escalation plan.
  required final pulumi.Input<String> contactId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more configuration blocks for specifying a list of stages that the escalation plan or engagement plan uses to engage contacts and contact methods. See Stage below for more details.
  required final pulumi.Input<List<PlanStage>> stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': contactId,
      'region': ?region,
      'stages':
          pulumi
              .Input.mapInputValue<List<PlanStage>, List<Map<String, dynamic>>>(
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
      contactId: pulumi.decodeInput(map['contactId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stages: pulumi.decodeInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, PlanStage.fromMap),
      ),
    );
  }
}
