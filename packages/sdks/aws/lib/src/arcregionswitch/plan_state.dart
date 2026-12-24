// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_associated_alarm.dart';
import 'plan_report_configuration.dart';
import 'plan_timeouts.dart';
import 'plan_trigger.dart';
import 'plan_workflow.dart';

/// Input properties used for looking up and filtering Plan resources.
class const PlanState({
  /// ARN of the plan.
  final pulumi.Input<String?>? arn,

  /// CloudWatch alarms associated with the plan. See `associatedAlarms` Block for details.
  final pulumi.Input<List<PlanAssociatedAlarm>?>? associatedAlarms,

  /// Description of the plan.
  final pulumi.Input<String?>? description,

  /// ARN of the IAM role that ARC Region Switch will assume to execute the plan.
  final pulumi.Input<String?>? executionRole,

  /// Name of the plan. Must be unique within the account.
  final pulumi.Input<String?>? name,

  /// Primary region for the plan.
  final pulumi.Input<String?>? primaryRegion,

  /// Recovery approach for the plan. Valid values: `activeActive`, `activePassive`.
  final pulumi.Input<String?>? recoveryApproach,

  /// Recovery time objective in minutes.
  final pulumi.Input<int?>? recoveryTimeObjectiveMinutes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS regions involved in the plan. Must contain at least 2 regions.
  final pulumi.Input<List<String>?>? regions,

  /// Configuration for automated execution reports. See `reportConfiguration` Block for details.
  final pulumi.Input<List<PlanReportConfiguration>?>? reportConfigurations,

  /// Whether to enable service quota checks for the plan.
  final pulumi.Input<bool?>? serviceQuotaChecksEnabled,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<PlanTimeouts?>? timeouts,

  /// Triggers that can initiate the plan execution. See `triggers` Block for details.
  final pulumi.Input<List<PlanTrigger>?>? triggers,

  /// Workflows that define the steps to execute. See `workflow` Block for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<PlanWorkflow>?>? workflows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associatedAlarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanAssociatedAlarm>,
            List<Map<String, dynamic>>
          >(
            associatedAlarms,
            (value) =>
                pulumi.Input.encodeList<
                  PlanAssociatedAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'executionRole': ?executionRole,
      'name': ?name,
      'primaryRegion': ?primaryRegion,
      'recoveryApproach': ?recoveryApproach,
      'recoveryTimeObjectiveMinutes': ?recoveryTimeObjectiveMinutes,
      'region': ?region,
      'regions': ?regions,
      'reportConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanReportConfiguration>,
            List<Map<String, dynamic>>
          >(
            reportConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PlanReportConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceQuotaChecksEnabled': ?serviceQuotaChecksEnabled,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PlanTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<PlanTrigger, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'workflows':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflow>,
            List<Map<String, dynamic>>
          >(
            workflows,
            (value) =>
                pulumi.Input.encodeList<PlanWorkflow, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associatedAlarms: pulumi.decodeOptionalInput(
        map['associatedAlarms'],
        (value) => pulumi.decodeObjectList(value, PlanAssociatedAlarm.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionRole: pulumi.decodeOptionalInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryRegion: pulumi.decodeOptionalInput(
        map['primaryRegion'],
        pulumi.decodeString,
      ),
      recoveryApproach: pulumi.decodeOptionalInput(
        map['recoveryApproach'],
        pulumi.decodeString,
      ),
      recoveryTimeObjectiveMinutes: pulumi.decodeOptionalInput(
        map['recoveryTimeObjectiveMinutes'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reportConfigurations: pulumi.decodeOptionalInput(
        map['reportConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, PlanReportConfiguration.fromMap),
      ),
      serviceQuotaChecksEnabled: pulumi.decodeOptionalInput(
        map['serviceQuotaChecksEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PlanTimeouts.fromMap,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(value, PlanTrigger.fromMap),
      ),
      workflows: pulumi.decodeOptionalInput(
        map['workflows'],
        (value) => pulumi.decodeObjectList(value, PlanWorkflow.fromMap),
      ),
    );
  }
}
