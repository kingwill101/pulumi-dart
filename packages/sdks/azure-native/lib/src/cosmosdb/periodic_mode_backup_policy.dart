// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_migration_state.dart';
import 'periodic_mode_properties.dart';

/// The object representing periodic mode backup policy.
class const PeriodicModeBackupPolicy({
  /// The object representing the state of the migration between the backup policies.
  final pulumi.Input<BackupPolicyMigrationState?>? migrationState,

  /// Configuration values for periodic mode backup
  final pulumi.Input<PeriodicModeProperties?>? periodicModeProperties,

  /// Describes the mode of backups.
  /// Expected value is 'Periodic'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationState':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyMigrationState,
            Map<String, dynamic>
          >(migrationState, (value) => value.toMap()),
      'periodicModeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PeriodicModeProperties,
            Map<String, dynamic>
          >(periodicModeProperties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationState: pulumi.decodeOptionalObjectInput(
        map['migrationState'],
        BackupPolicyMigrationState.fromMap,
      ),
      periodicModeProperties: pulumi.decodeOptionalObjectInput(
        map['periodicModeProperties'],
        PeriodicModeProperties.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
