// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response_alloydb_v1alpha.dart';
import 'quantity_based_retention_response_alloydb_v1alpha.dart';
import 'time_based_retention_response_alloydb_v1alpha.dart';
import 'weekly_schedule_response_alloydb_v1alpha.dart';

/// Message describing the user-specified automated backup policy. All fields in the automated backup policy are optional. Defaults for each field are provided if they are not set.
class const AutomatedBackupPolicyResponseAlloydbV1alpha({
  /// The length of the time window during which a backup can be taken. If a backup does not succeed within this time window, it will be canceled and considered failed. The backup window must be at least 5 minutes long. There is no upper bound on the window. If not set, it defaults to 1 hour.
  required final pulumi.Input<String> backupWindow,

  /// Whether automated automated backups are enabled. If not set, defaults to true.
  required final pulumi.Input<bool> enabled,

  /// Optional. The encryption config can be specified to encrypt the backups with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  required final pulumi.Input<EncryptionConfigResponseAlloydbV1alpha>
  encryptionConfig,

  /// Labels to apply to backups created using this configuration.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location where the backup will be stored. Currently, the only supported option is to store the backup in the same region as the cluster. If empty, defaults to the region of the cluster.
  required final pulumi.Input<String> location,

  /// Quantity-based Backup retention policy to retain recent backups.
  required final pulumi.Input<QuantityBasedRetentionResponseAlloydbV1alpha>
  quantityBasedRetention,

  /// Time-based Backup retention policy.
  required final pulumi.Input<TimeBasedRetentionResponseAlloydbV1alpha>
  timeBasedRetention,

  /// Weekly schedule for the Backup.
  required final pulumi.Input<WeeklyScheduleResponseAlloydbV1alpha>
  weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow': backupWindow,
      'enabled': enabled,
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'labels': labels,
      'location': location,
      'quantityBasedRetention':
          pulumi.Input.mapInputValue<
            QuantityBasedRetentionResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(quantityBasedRetention, (value) => value.toMap()),
      'timeBasedRetention':
          pulumi.Input.mapInputValue<
            TimeBasedRetentionResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(timeBasedRetention, (value) => value.toMap()),
      'weeklySchedule':
          pulumi.Input.mapInputValue<
            WeeklyScheduleResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponseAlloydbV1alpha.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      quantityBasedRetention: pulumi.decodeObjectInput(
        map['quantityBasedRetention'],
        QuantityBasedRetentionResponseAlloydbV1alpha.fromMap,
      ),
      timeBasedRetention: pulumi.decodeObjectInput(
        map['timeBasedRetention'],
        TimeBasedRetentionResponseAlloydbV1alpha.fromMap,
      ),
      weeklySchedule: pulumi.decodeObjectInput(
        map['weeklySchedule'],
        WeeklyScheduleResponseAlloydbV1alpha.fromMap,
      ),
    );
  }
}
