// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_rule_copy_action.dart';
import 'plan_rule_lifecycle.dart';
import 'plan_rule_scan_action.dart';

class const PlanRule({
  /// Amount of time in minutes AWS Backup attempts a backup before canceling the job and returning an error.
  final pulumi.Input<int?>? completionWindow,

  /// Configuration block(s) with copy operation settings. Detailed below.
  final pulumi.Input<List<PlanRuleCopyAction>?>? copyActions,

  /// Enable continuous backups for supported resources.
  final pulumi.Input<bool?>? enableContinuousBackup,

  /// Lifecycle that defines when a protected resource is transitioned to cold storage and when it expires. Detailed below.
  final pulumi.Input<PlanRuleLifecycle?>? lifecycle,

  /// Metadata that you can assign to help organize the resources that you create.
  final pulumi.Input<Map<String, String>?>? recoveryPointTags,

  /// Uniquely identifies a rule that is used to schedule the backup of a selection of resources.
  final pulumi.Input<String?>? ruleId,

  /// Display name for a backup rule.
  required final pulumi.Input<String> ruleName,

  /// Block for scanning configuration for the backup rule and includes the malware scanner, and scan mode of either full or incremental. Detailed below.
  final pulumi.Input<List<PlanRuleScanAction>?>? scanActions,

  /// CRON expression specifying when AWS Backup initiates a backup job.
  final pulumi.Input<String?>? schedule,

  /// Timezone in which the schedule expression is set. Default value: `"Etc/UTC"`.
  final pulumi.Input<String?>? scheduleExpressionTimezone,

  /// Amount of time in minutes before beginning a backup.
  final pulumi.Input<int?>? startWindow,

  /// ARN of a logically air-gapped vault. ARN must be in the same account and region. If provided, supported fully managed resources back up directly to logically air-gapped vault, while other supported resources create a temporary (billable) snapshot in backup vault, then copy it to logically air-gapped vault. Unsupported resources only back up to the specified backup vault.
  final pulumi.Input<String?>? targetLogicallyAirGappedBackupVaultArn,

  /// Name of a logical container where backups are stored.
  required final pulumi.Input<String> targetVaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionWindow': ?completionWindow,
      'copyActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanRuleCopyAction>,
            List<Map<String, dynamic>>
          >(
            copyActions,
            (value) =>
                pulumi.Input.encodeList<
                  PlanRuleCopyAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableContinuousBackup': ?enableContinuousBackup,
      'lifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            PlanRuleLifecycle,
            Map<String, dynamic>
          >(lifecycle, (value) => value.toMap()),
      'recoveryPointTags': ?recoveryPointTags,
      'ruleId': ?ruleId,
      'ruleName': ruleName,
      'scanActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanRuleScanAction>,
            List<Map<String, dynamic>>
          >(
            scanActions,
            (value) =>
                pulumi.Input.encodeList<
                  PlanRuleScanAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedule': ?schedule,
      'scheduleExpressionTimezone': ?scheduleExpressionTimezone,
      'startWindow': ?startWindow,
      'targetLogicallyAirGappedBackupVaultArn':
          ?targetLogicallyAirGappedBackupVaultArn,
      'targetVaultName': targetVaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionWindow: pulumi.decodeOptionalInput(
        map['completionWindow'],
        pulumi.decodeInt,
      ),
      copyActions: pulumi.decodeOptionalInput(
        map['copyActions'],
        (value) => pulumi.decodeObjectList(value, PlanRuleCopyAction.fromMap),
      ),
      enableContinuousBackup: pulumi.decodeOptionalInput(
        map['enableContinuousBackup'],
        pulumi.decodeBool,
      ),
      lifecycle: pulumi.decodeOptionalObjectInput(
        map['lifecycle'],
        PlanRuleLifecycle.fromMap,
      ),
      recoveryPointTags: pulumi.decodeOptionalInput(
        map['recoveryPointTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      scanActions: pulumi.decodeOptionalInput(
        map['scanActions'],
        (value) => pulumi.decodeObjectList(value, PlanRuleScanAction.fromMap),
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      scheduleExpressionTimezone: pulumi.decodeOptionalInput(
        map['scheduleExpressionTimezone'],
        pulumi.decodeString,
      ),
      startWindow: pulumi.decodeOptionalInput(
        map['startWindow'],
        pulumi.decodeInt,
      ),
      targetLogicallyAirGappedBackupVaultArn: pulumi.decodeOptionalInput(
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
