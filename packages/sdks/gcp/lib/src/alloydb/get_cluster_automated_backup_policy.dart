// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_automated_backup_policy_encryption_config.dart';
import 'get_cluster_automated_backup_policy_quantity_based_retention.dart';
import 'get_cluster_automated_backup_policy_time_based_retention.dart';
import 'get_cluster_automated_backup_policy_weekly_schedule.dart';

class const GetClusterAutomatedBackupPolicy({
  /// The length of the time window during which a backup can be taken. If a backup does not succeed within this time window, it will be canceled and considered failed.
  ///
  /// The backup window must be at least 5 minutes long. There is no upper bound on the window. If not set, it will default to 1 hour.
  ///
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  required final pulumi.Input<String> backupWindow,

  /// Whether automated backups are enabled.
  required final pulumi.Input<bool> enabled,

  /// EncryptionConfig describes the encryption config of a cluster or a backup that is encrypted with a CMEK (customer-managed encryption key).
  required final pulumi.Input<
    List<GetClusterAutomatedBackupPolicyEncryptionConfig>
  >
  encryptionConfigs,

  /// Labels to apply to backups created using this configuration.
  required final pulumi.Input<Map<String, String>> labels,

  /// (optional)
  /// The canonical id of the location.If it is not provided, the provider project is used. For example: us-east1.
  required final pulumi.Input<String> location,

  /// Quantity-based Backup retention policy to retain recent backups. Conflicts with 'time_based_retention', both can't be set together.
  required final pulumi.Input<
    List<GetClusterAutomatedBackupPolicyQuantityBasedRetention>
  >
  quantityBasedRetentions,

  /// Time-based Backup retention policy. Conflicts with 'quantity_based_retention', both can't be set together.
  required final pulumi.Input<
    List<GetClusterAutomatedBackupPolicyTimeBasedRetention>
  >
  timeBasedRetentions,

  /// Weekly schedule for the Backup.
  required final pulumi.Input<
    List<GetClusterAutomatedBackupPolicyWeeklySchedule>
  >
  weeklySchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow': backupWindow,
      'enabled': enabled,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterAutomatedBackupPolicyEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterAutomatedBackupPolicyEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': labels,
      'location': location,
      'quantityBasedRetentions':
          pulumi.Input.mapInputValue<
            List<GetClusterAutomatedBackupPolicyQuantityBasedRetention>,
            List<Map<String, dynamic>>
          >(
            quantityBasedRetentions,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterAutomatedBackupPolicyQuantityBasedRetention,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeBasedRetentions':
          pulumi.Input.mapInputValue<
            List<GetClusterAutomatedBackupPolicyTimeBasedRetention>,
            List<Map<String, dynamic>>
          >(
            timeBasedRetentions,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterAutomatedBackupPolicyTimeBasedRetention,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklySchedules':
          pulumi.Input.mapInputValue<
            List<GetClusterAutomatedBackupPolicyWeeklySchedule>,
            List<Map<String, dynamic>>
          >(
            weeklySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterAutomatedBackupPolicyWeeklySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupPolicyEncryptionConfig.fromMap,
        ),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      quantityBasedRetentions: pulumi.decodeInput(
        map['quantityBasedRetentions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupPolicyQuantityBasedRetention.fromMap,
        ),
      ),
      timeBasedRetentions: pulumi.decodeInput(
        map['timeBasedRetentions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupPolicyTimeBasedRetention.fromMap,
        ),
      ),
      weeklySchedules: pulumi.decodeInput(
        map['weeklySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutomatedBackupPolicyWeeklySchedule.fromMap,
        ),
      ),
    );
  }
}
