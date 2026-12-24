// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_vmworkload_protection_policy_backup.dart';
import 'policy_vmworkload_protection_policy_retention_daily.dart';
import 'policy_vmworkload_protection_policy_retention_monthly.dart';
import 'policy_vmworkload_protection_policy_retention_weekly.dart';
import 'policy_vmworkload_protection_policy_retention_yearly.dart';
import 'policy_vmworkload_protection_policy_simple_retention.dart';

class const PolicyVMWorkloadProtectionPolicy({
  /// A `backup` block as defined below.
  required final pulumi.Input<PolicyVMWorkloadProtectionPolicyBackup> backup,

  /// The type of the VM Workload Backup Policy. Possible values are `Differential`, `Full`, `Incremental` and `Log`.
  required final pulumi.Input<String> policyType,

  /// A `retentionDaily` block as defined below.
  final pulumi.Input<PolicyVMWorkloadProtectionPolicyRetentionDaily?>?
  retentionDaily,

  /// A `retentionMonthly` block as defined below.
  final pulumi.Input<PolicyVMWorkloadProtectionPolicyRetentionMonthly?>?
  retentionMonthly,

  /// A `retentionWeekly` block as defined below.
  final pulumi.Input<PolicyVMWorkloadProtectionPolicyRetentionWeekly?>?
  retentionWeekly,

  /// A `retentionYearly` block as defined below.
  final pulumi.Input<PolicyVMWorkloadProtectionPolicyRetentionYearly?>?
  retentionYearly,

  /// A `simpleRetention` block as defined below.
  final pulumi.Input<PolicyVMWorkloadProtectionPolicySimpleRetention?>?
  simpleRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          pulumi.Input.mapInputValue<
            PolicyVMWorkloadProtectionPolicyBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'policyType': policyType,
      'retentionDaily':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadProtectionPolicyRetentionDaily,
            Map<String, dynamic>
          >(retentionDaily, (value) => value.toMap()),
      'retentionMonthly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadProtectionPolicyRetentionMonthly,
            Map<String, dynamic>
          >(retentionMonthly, (value) => value.toMap()),
      'retentionWeekly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadProtectionPolicyRetentionWeekly,
            Map<String, dynamic>
          >(retentionWeekly, (value) => value.toMap()),
      'retentionYearly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadProtectionPolicyRetentionYearly,
            Map<String, dynamic>
          >(retentionYearly, (value) => value.toMap()),
      'simpleRetention':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadProtectionPolicySimpleRetention,
            Map<String, dynamic>
          >(simpleRetention, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeObjectInput(
        map['backup'],
        PolicyVMWorkloadProtectionPolicyBackup.fromMap,
      ),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
      retentionDaily: pulumi.decodeOptionalObjectInput(
        map['retentionDaily'],
        PolicyVMWorkloadProtectionPolicyRetentionDaily.fromMap,
      ),
      retentionMonthly: pulumi.decodeOptionalObjectInput(
        map['retentionMonthly'],
        PolicyVMWorkloadProtectionPolicyRetentionMonthly.fromMap,
      ),
      retentionWeekly: pulumi.decodeOptionalObjectInput(
        map['retentionWeekly'],
        PolicyVMWorkloadProtectionPolicyRetentionWeekly.fromMap,
      ),
      retentionYearly: pulumi.decodeOptionalObjectInput(
        map['retentionYearly'],
        PolicyVMWorkloadProtectionPolicyRetentionYearly.fromMap,
      ),
      simpleRetention: pulumi.decodeOptionalObjectInput(
        map['simpleRetention'],
        PolicyVMWorkloadProtectionPolicySimpleRetention.fromMap,
      ),
    );
  }
}
