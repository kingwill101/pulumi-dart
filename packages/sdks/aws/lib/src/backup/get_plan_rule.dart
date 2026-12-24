// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_rule_copy_action.dart';
import 'get_plan_rule_lifecycle.dart';
import 'get_plan_rule_scan_action.dart';

class const GetPlanRule({
  /// Amount of time in minutes AWS Backup attempts a backup before canceling the job and returning an error.
  required final pulumi.Input<int> completionWindow,

  /// Configuration block(s) with copy operation settings. See below.
  required final pulumi.Input<List<GetPlanRuleCopyAction>> copyActions,

  /// Whether AWS Backup creates continuous backups.
  required final pulumi.Input<bool> enableContinuousBackup,

  /// Lifecycle defining when a recovery point transitions to cold storage and when it expires. See below.
  required final pulumi.Input<List<GetPlanRuleLifecycle>> lifecycles,

  /// Metadata that you can assign to help organize the resources that you create.
  final pulumi.Input<Map<String, String>?>? recoveryPointTags,

  /// Uniquely identifies a rule that is used to schedule the backup of a selection of resources.
  required final pulumi.Input<String> ruleId,

  /// Display name of a backup rule.
  required final pulumi.Input<String> ruleName,

  /// Configuration block(s) with malware scanning settings. See below.
  required final pulumi.Input<List<GetPlanRuleScanAction>> scanActions,

  /// CRON expression specifying when AWS Backup initiates a backup job.
  required final pulumi.Input<String> schedule,

  /// Timezone in which the schedule expression is set.
  required final pulumi.Input<String> scheduleExpressionTimezone,

  /// Amount of time in minutes before beginning a backup.
  required final pulumi.Input<int> startWindow,

  /// ARN of the logically air-gapped backup vault where the recovery point is copied.
  required final pulumi.Input<String> targetLogicallyAirGappedBackupVaultArn,

  /// Name of a logical container where backups are stored.
  required final pulumi.Input<String> targetVaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionWindow': completionWindow,
      'copyActions':
          pulumi.Input.mapInputValue<
            List<GetPlanRuleCopyAction>,
            List<Map<String, dynamic>>
          >(
            copyActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanRuleCopyAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableContinuousBackup': enableContinuousBackup,
      'lifecycles':
          pulumi.Input.mapInputValue<
            List<GetPlanRuleLifecycle>,
            List<Map<String, dynamic>>
          >(
            lifecycles,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanRuleLifecycle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryPointTags': ?recoveryPointTags,
      'ruleId': ruleId,
      'ruleName': ruleName,
      'scanActions':
          pulumi.Input.mapInputValue<
            List<GetPlanRuleScanAction>,
            List<Map<String, dynamic>>
          >(
            scanActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanRuleScanAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedule': schedule,
      'scheduleExpressionTimezone': scheduleExpressionTimezone,
      'startWindow': startWindow,
      'targetLogicallyAirGappedBackupVaultArn':
          targetLogicallyAirGappedBackupVaultArn,
      'targetVaultName': targetVaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionWindow: pulumi.decodeInput(
        map['completionWindow'],
        pulumi.decodeInt,
      ),
      copyActions: pulumi.decodeInput(
        map['copyActions'],
        (value) =>
            pulumi.decodeObjectList(value, GetPlanRuleCopyAction.fromMap),
      ),
      enableContinuousBackup: pulumi.decodeInput(
        map['enableContinuousBackup'],
        pulumi.decodeBool,
      ),
      lifecycles: pulumi.decodeInput(
        map['lifecycles'],
        (value) => pulumi.decodeObjectList(value, GetPlanRuleLifecycle.fromMap),
      ),
      recoveryPointTags: pulumi.decodeOptionalInput(
        map['recoveryPointTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      scanActions: pulumi.decodeInput(
        map['scanActions'],
        (value) =>
            pulumi.decodeObjectList(value, GetPlanRuleScanAction.fromMap),
      ),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      scheduleExpressionTimezone: pulumi.decodeInput(
        map['scheduleExpressionTimezone'],
        pulumi.decodeString,
      ),
      startWindow: pulumi.decodeInput(map['startWindow'], pulumi.decodeInt),
      targetLogicallyAirGappedBackupVaultArn: pulumi.decodeInput(
        map['targetLogicallyAirGappedBackupVaultArn'],
        pulumi.decodeString,
      ),
      targetVaultName: pulumi.decodeInput(
        map['targetVaultName'],
        pulumi.decodeString,
      ),
    );
  }
}
