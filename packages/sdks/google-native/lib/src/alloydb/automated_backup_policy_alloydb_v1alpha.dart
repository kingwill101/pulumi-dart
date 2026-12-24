// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_alloydb_v1alpha.dart';
import 'quantity_based_retention_alloydb_v1alpha.dart';
import 'time_based_retention_alloydb_v1alpha.dart';
import 'weekly_schedule_alloydb_v1alpha.dart';

/// Message describing the user-specified automated backup policy. All fields in the automated backup policy are optional. Defaults for each field are provided if they are not set.
class const AutomatedBackupPolicyAlloydbV1alpha({
  /// The length of the time window during which a backup can be taken. If a backup does not succeed within this time window, it will be canceled and considered failed. The backup window must be at least 5 minutes long. There is no upper bound on the window. If not set, it defaults to 1 hour.
  final pulumi.Input<String?>? backupWindow,

  /// Whether automated automated backups are enabled. If not set, defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// Optional. The encryption config can be specified to encrypt the backups with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  final pulumi.Input<EncryptionConfigAlloydbV1alpha?>? encryptionConfig,

  /// Labels to apply to backups created using this configuration.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the backup will be stored. Currently, the only supported option is to store the backup in the same region as the cluster. If empty, defaults to the region of the cluster.
  final pulumi.Input<String?>? location,

  /// Quantity-based Backup retention policy to retain recent backups.
  final pulumi.Input<QuantityBasedRetentionAlloydbV1alpha?>?
  quantityBasedRetention,

  /// Time-based Backup retention policy.
  final pulumi.Input<TimeBasedRetentionAlloydbV1alpha?>? timeBasedRetention,

  /// Weekly schedule for the Backup.
  final pulumi.Input<WeeklyScheduleAlloydbV1alpha?>? weeklySchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow': ?backupWindow,
      'enabled': ?enabled,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfigAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'quantityBasedRetention':
          ?pulumi.Input.mapOptionalInputValue<
            QuantityBasedRetentionAlloydbV1alpha,
            Map<String, dynamic>
          >(quantityBasedRetention, (value) => value.toMap()),
      'timeBasedRetention':
          ?pulumi.Input.mapOptionalInputValue<
            TimeBasedRetentionAlloydbV1alpha,
            Map<String, dynamic>
          >(timeBasedRetention, (value) => value.toMap()),
      'weeklySchedule':
          ?pulumi.Input.mapOptionalInputValue<
            WeeklyScheduleAlloydbV1alpha,
            Map<String, dynamic>
          >(weeklySchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeOptionalInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfigAlloydbV1alpha.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      quantityBasedRetention: pulumi.decodeOptionalObjectInput(
        map['quantityBasedRetention'],
        QuantityBasedRetentionAlloydbV1alpha.fromMap,
      ),
      timeBasedRetention: pulumi.decodeOptionalObjectInput(
        map['timeBasedRetention'],
        TimeBasedRetentionAlloydbV1alpha.fromMap,
      ),
      weeklySchedule: pulumi.decodeOptionalObjectInput(
        map['weeklySchedule'],
        WeeklyScheduleAlloydbV1alpha.fromMap,
      ),
    );
  }
}
