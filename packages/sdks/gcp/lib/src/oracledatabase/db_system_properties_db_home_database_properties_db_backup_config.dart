// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_system_properties_db_home_database_properties_db_backup_config_backup_destination_detail.dart';

class const DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfig({
  /// If set to true, enables automatic backups on the database.
  final pulumi.Input<bool?>? autoBackupEnabled,

  /// Possible values:
  /// MONDAY
  /// TUESDAY
  /// WEDNESDAY
  /// THURSDAY
  /// FRIDAY
  /// SATURDAY
  /// SUNDAY
  final pulumi.Input<String?>? autoFullBackupDay,

  /// The window in which the full backup should be performed on the database.
  /// If no value is provided, the default is anytime.
  /// Possible values:
  /// SLOT_ONE
  /// SLOT_TWO
  /// SLOT_THREE
  /// SLOT_FOUR
  /// SLOT_FIVE
  /// SLOT_SIX
  /// SLOT_SEVEN
  /// SLOT_EIGHT
  /// SLOT_NINE
  /// SLOT_TEN
  /// SLOT_ELEVEN
  /// SLOT_TWELVE
  final pulumi.Input<String?>? autoFullBackupWindow,

  /// The window in which the incremental backup should be performed on the
  /// database. If no value is provided, the default is anytime except the auto
  /// full backup day.
  /// Possible values:
  /// SLOT_ONE
  /// SLOT_TWO
  /// SLOT_THREE
  /// SLOT_FOUR
  /// SLOT_FIVE
  /// SLOT_SIX
  /// SLOT_SEVEN
  /// SLOT_EIGHT
  /// SLOT_NINE
  /// SLOT_TEN
  /// SLOT_ELEVEN
  /// SLOT_TWELVE
  final pulumi.Input<String?>? autoIncrementalBackupWindow,

  /// This defines when the backups will be deleted after Database termination.
  /// Possible values:
  /// DELETE_IMMEDIATELY
  /// DELETE_AFTER_RETENTION_PERIOD
  final pulumi.Input<String?>? backupDeletionPolicy,

  /// Details of the database backup destinations.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfigBackupDestinationDetail
    >?
  >?
  backupDestinationDetails,

  /// The number of days an automatic backup is retained before being
  /// automatically deleted. This value determines the earliest point in time to
  /// which a database can be restored. Min: 1, Max: 60.
  final pulumi.Input<int?>? retentionPeriodDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoBackupEnabled': ?autoBackupEnabled,
      'autoFullBackupDay': ?autoFullBackupDay,
      'autoFullBackupWindow': ?autoFullBackupWindow,
      'autoIncrementalBackupWindow': ?autoIncrementalBackupWindow,
      'backupDeletionPolicy': ?backupDeletionPolicy,
      'backupDestinationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfigBackupDestinationDetail
            >,
            List<Map<String, dynamic>>
          >(
            backupDestinationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfigBackupDestinationDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'retentionPeriodDays': ?retentionPeriodDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoBackupEnabled: pulumi.decodeOptionalInput(
        map['autoBackupEnabled'],
        pulumi.decodeBool,
      ),
      autoFullBackupDay: pulumi.decodeOptionalInput(
        map['autoFullBackupDay'],
        pulumi.decodeString,
      ),
      autoFullBackupWindow: pulumi.decodeOptionalInput(
        map['autoFullBackupWindow'],
        pulumi.decodeString,
      ),
      autoIncrementalBackupWindow: pulumi.decodeOptionalInput(
        map['autoIncrementalBackupWindow'],
        pulumi.decodeString,
      ),
      backupDeletionPolicy: pulumi.decodeOptionalInput(
        map['backupDeletionPolicy'],
        pulumi.decodeString,
      ),
      backupDestinationDetails: pulumi.decodeOptionalInput(
        map['backupDestinationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfigBackupDestinationDetail
              .fromMap,
        ),
      ),
      retentionPeriodDays: pulumi.decodeOptionalInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
