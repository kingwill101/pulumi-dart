// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_testing_plan_recovery_point_selection.dart';

/// Input properties used for looking up and filtering RestoreTestingPlan resources.
class const RestoreTestingPlanState({
  /// ARN of the Restore Testing Plan.
  final pulumi.Input<String?>? arn,

  /// Name of the restore testing plan. Must be between 1 and 50 characters long and contain only alphanumeric characters and underscores.
  final pulumi.Input<String?>? name,

  /// Recovery point selection configuration. See `recoveryPointSelection` below.
  final pulumi.Input<RestoreTestingPlanRecoveryPointSelection?>?
  recoveryPointSelection,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schedule expression for the restore testing plan.
  final pulumi.Input<String?>? scheduleExpression,

  /// Timezone for the schedule expression. If not provided, the state value will be used.
  final pulumi.Input<String?>? scheduleExpressionTimezone,

  /// Number of hours in the start window for the restore testing plan. Must be between 1 and 168.
  final pulumi.Input<int?>? startWindowHours,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'recoveryPointSelection':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreTestingPlanRecoveryPointSelection,
            Map<String, dynamic>
          >(recoveryPointSelection, (value) => value.toMap()),
      'region': ?region,
      'scheduleExpression': ?scheduleExpression,
      'scheduleExpressionTimezone': ?scheduleExpressionTimezone,
      'startWindowHours': ?startWindowHours,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointSelection: pulumi.decodeOptionalObjectInput(
        map['recoveryPointSelection'],
        RestoreTestingPlanRecoveryPointSelection.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeOptionalInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
      scheduleExpressionTimezone: pulumi.decodeOptionalInput(
        map['scheduleExpressionTimezone'],
        pulumi.decodeString,
      ),
      startWindowHours: pulumi.decodeOptionalInput(
        map['startWindowHours'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
