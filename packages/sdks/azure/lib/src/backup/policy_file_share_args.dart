// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_file_share_backup.dart';
import 'policy_file_share_retention_daily.dart';
import 'policy_file_share_retention_monthly.dart';
import 'policy_file_share_retention_weekly.dart';
import 'policy_file_share_retention_yearly.dart';

/// {@template pulumi_backup_policy_file_share_policy_file_share_args_doc}
/// The set of arguments for PolicyFileShare.
/// {@endtemplate}
/// {@macro pulumi_backup_policy_file_share_policy_file_share_args_doc}
class const PolicyFileShareArgs({
  /// Configures the Policy backup frequency and times as documented in the `backup` block below.
  required final pulumi.Input<PolicyFileShareBackup> backup,

  /// The backup tier to use. Possible values are `vault-standard` and `snapshot`. Defaults to `snapshot`.
  ///
  /// &gt; **Note:** When `backupTier` is set to `vault-standard`, the `snapshotRetentionInDays` value must be less than the `retentionDaily` count.
  final pulumi.Input<String?>? backupTier,

  /// Specifies the name of the policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which to create the policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Configures the policy daily retention as documented in the `retentionDaily` block below.
  required final pulumi.Input<PolicyFileShareRetentionDaily> retentionDaily,

  /// Configures the policy monthly retention as documented in the `retentionMonthly` block below.
  final pulumi.Input<PolicyFileShareRetentionMonthly?>? retentionMonthly,

  /// Configures the policy weekly retention as documented in the `retentionWeekly` block below.
  final pulumi.Input<PolicyFileShareRetentionWeekly?>? retentionWeekly,

  /// Configures the policy yearly retention as documented in the `retentionYearly` block below.
  final pulumi.Input<PolicyFileShareRetentionYearly?>? retentionYearly,

  /// The number of days to retain the snapshots. Defaults to `0`.
  final pulumi.Input<int?>? snapshotRetentionInDays,

  /// Specifies the timezone. [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/). Defaults to `UTC`
  ///
  /// &gt; **Note:** The maximum number of snapshots that Azure Files can retain is 200. If your combined snapshot count exceeds 200 based on your retention policies, it will result in an error. See [this](https://docs.microsoft.com/azure/backup/backup-azure-files-faq#what-is-the-maximum-retention-i-can-configure-for-backups) article for more information.
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          pulumi.Input.mapInputValue<
            PolicyFileShareBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'backupTier': ?backupTier,
      'name': ?name,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'retentionDaily':
          pulumi.Input.mapInputValue<
            PolicyFileShareRetentionDaily,
            Map<String, dynamic>
          >(retentionDaily, (value) => value.toMap()),
      'retentionMonthly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyFileShareRetentionMonthly,
            Map<String, dynamic>
          >(retentionMonthly, (value) => value.toMap()),
      'retentionWeekly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyFileShareRetentionWeekly,
            Map<String, dynamic>
          >(retentionWeekly, (value) => value.toMap()),
      'retentionYearly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyFileShareRetentionYearly,
            Map<String, dynamic>
          >(retentionYearly, (value) => value.toMap()),
      'snapshotRetentionInDays': ?snapshotRetentionInDays,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeObjectInput(
        map['backup'],
        PolicyFileShareBackup.fromMap,
      ),
      backupTier: pulumi.decodeOptionalInput(
        map['backupTier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDaily: pulumi.decodeObjectInput(
        map['retentionDaily'],
        PolicyFileShareRetentionDaily.fromMap,
      ),
      retentionMonthly: pulumi.decodeOptionalObjectInput(
        map['retentionMonthly'],
        PolicyFileShareRetentionMonthly.fromMap,
      ),
      retentionWeekly: pulumi.decodeOptionalObjectInput(
        map['retentionWeekly'],
        PolicyFileShareRetentionWeekly.fromMap,
      ),
      retentionYearly: pulumi.decodeOptionalObjectInput(
        map['retentionYearly'],
        PolicyFileShareRetentionYearly.fromMap,
      ),
      snapshotRetentionInDays: pulumi.decodeOptionalInput(
        map['snapshotRetentionInDays'],
        pulumi.decodeInt,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
