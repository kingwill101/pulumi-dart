// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_vmbackup.dart';
import 'policy_vminstant_restore_resource_group.dart';
import 'policy_vmretention_daily.dart';
import 'policy_vmretention_monthly.dart';
import 'policy_vmretention_weekly.dart';
import 'policy_vmretention_yearly.dart';
import 'policy_vmtiering_policy.dart';

/// {@template pulumi_backup_policy_vm_policy_vmargs_doc}
/// The set of arguments for PolicyVM.
/// {@endtemplate}
/// {@macro pulumi_backup_policy_vm_policy_vmargs_doc}
class const PolicyVMArgs({
  /// Configures the Policy backup frequency, times & days as documented in the `backup` block below.
  required final pulumi.Input<PolicyVMBackup> backup,

  /// The consistency type for the backup policy. The only possible value is `OnlyCrashConsistent`.
  ///
  /// &gt; **Note:** `consistencyType` can only be specified when `policyType` is `V2`.
  final pulumi.Input<String?>? consistencyType,

  /// Specifies the instant restore resource group name as documented in the `instantRestoreResourceGroup` block below.
  final pulumi.Input<PolicyVMInstantRestoreResourceGroup?>?
  instantRestoreResourceGroup,

  /// Specifies the instant restore retention range in days. Possible values are between `1` and `5` when `policyType` is `V1`, and `1` to `30` when `policyType` is `V2`.
  ///
  /// &gt; **Note:** `instantRestoreRetentionDays` **must** be set to `5` if the backup frequency is set to `Weekly`.
  final pulumi.Input<int?>? instantRestoreRetentionDays,

  /// Specifies the name of the Backup Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Type of the Backup Policy. Possible values are `V1` and `V2` where `V2` stands for the Enhanced Policy. Defaults to `V1`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? policyType,

  /// Specifies the name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which to create the policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Configures the policy daily retention as documented in the `retentionDaily` block below. Required when backup frequency is `Daily`.
  final pulumi.Input<PolicyVMRetentionDaily?>? retentionDaily,

  /// Configures the policy monthly retention as documented in the `retentionMonthly` block below.
  final pulumi.Input<PolicyVMRetentionMonthly?>? retentionMonthly,

  /// Configures the policy weekly retention as documented in the `retentionWeekly` block below. Required when backup frequency is `Weekly`.
  final pulumi.Input<PolicyVMRetentionWeekly?>? retentionWeekly,

  /// Configures the policy yearly retention as documented in the `retentionYearly` block below.
  final pulumi.Input<PolicyVMRetentionYearly?>? retentionYearly,

  /// A `tieringPolicy` block as defined below.
  final pulumi.Input<PolicyVMTieringPolicy?>? tieringPolicy,

  /// Specifies the timezone. [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/). Defaults to `UTC`
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          pulumi.Input.mapInputValue<PolicyVMBackup, Map<String, dynamic>>(
            backup,
            (value) => value.toMap(),
          ),
      'consistencyType': ?consistencyType,
      'instantRestoreResourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMInstantRestoreResourceGroup,
            Map<String, dynamic>
          >(instantRestoreResourceGroup, (value) => value.toMap()),
      'instantRestoreRetentionDays': ?instantRestoreRetentionDays,
      'name': ?name,
      'policyType': ?policyType,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'retentionDaily':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMRetentionDaily,
            Map<String, dynamic>
          >(retentionDaily, (value) => value.toMap()),
      'retentionMonthly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMRetentionMonthly,
            Map<String, dynamic>
          >(retentionMonthly, (value) => value.toMap()),
      'retentionWeekly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMRetentionWeekly,
            Map<String, dynamic>
          >(retentionWeekly, (value) => value.toMap()),
      'retentionYearly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMRetentionYearly,
            Map<String, dynamic>
          >(retentionYearly, (value) => value.toMap()),
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMTieringPolicy,
            Map<String, dynamic>
          >(tieringPolicy, (value) => value.toMap()),
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeObjectInput(map['backup'], PolicyVMBackup.fromMap),
      consistencyType: pulumi.decodeOptionalInput(
        map['consistencyType'],
        pulumi.decodeString,
      ),
      instantRestoreResourceGroup: pulumi.decodeOptionalObjectInput(
        map['instantRestoreResourceGroup'],
        PolicyVMInstantRestoreResourceGroup.fromMap,
      ),
      instantRestoreRetentionDays: pulumi.decodeOptionalInput(
        map['instantRestoreRetentionDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDaily: pulumi.decodeOptionalObjectInput(
        map['retentionDaily'],
        PolicyVMRetentionDaily.fromMap,
      ),
      retentionMonthly: pulumi.decodeOptionalObjectInput(
        map['retentionMonthly'],
        PolicyVMRetentionMonthly.fromMap,
      ),
      retentionWeekly: pulumi.decodeOptionalObjectInput(
        map['retentionWeekly'],
        PolicyVMRetentionWeekly.fromMap,
      ),
      retentionYearly: pulumi.decodeOptionalObjectInput(
        map['retentionYearly'],
        PolicyVMRetentionYearly.fromMap,
      ),
      tieringPolicy: pulumi.decodeOptionalObjectInput(
        map['tieringPolicy'],
        PolicyVMTieringPolicy.fromMap,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
