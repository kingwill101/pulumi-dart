// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_testing_plan_recovery_point_selection.dart';

/// {@template pulumi_backup_restore_testing_plan_restore_testing_plan_args_doc}
/// The set of arguments for RestoreTestingPlan.
/// {@endtemplate}
/// {@macro pulumi_backup_restore_testing_plan_restore_testing_plan_args_doc}
class const RestoreTestingPlanArgs({
  /// Name of the restore testing plan. Must be between 1 and 50 characters long and contain only alphanumeric characters and underscores.
  final pulumi.Input<String?>? name,

  /// Recovery point selection configuration. See `recoveryPointSelection` below.
  required final pulumi.Input<RestoreTestingPlanRecoveryPointSelection>
  recoveryPointSelection,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Schedule expression for the restore testing plan.
  required final pulumi.Input<String> scheduleExpression,

  /// Timezone for the schedule expression. If not provided, the state value will be used.
  final pulumi.Input<String?>? scheduleExpressionTimezone,

  /// Number of hours in the start window for the restore testing plan. Must be between 1 and 168.
  final pulumi.Input<int?>? startWindowHours,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recoveryPointSelection':
          pulumi.Input.mapInputValue<
            RestoreTestingPlanRecoveryPointSelection,
            Map<String, dynamic>
          >(recoveryPointSelection, (value) => value.toMap()),
      'region': ?region,
      'scheduleExpression': scheduleExpression,
      'scheduleExpressionTimezone': ?scheduleExpressionTimezone,
      'startWindowHours': ?startWindowHours,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryPointSelection: pulumi.decodeObjectInput(
        map['recoveryPointSelection'],
        RestoreTestingPlanRecoveryPointSelection.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeInput(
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
    );
  }
}
