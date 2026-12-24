// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_migration_state.dart';
import 'continuous_mode_properties.dart';

/// The object representing continuous mode backup policy.
class const ContinuousModeBackupPolicy({
  /// Configuration values for continuous mode backup
  final pulumi.Input<ContinuousModeProperties?>? continuousModeProperties,

  /// The object representing the state of the migration between the backup policies.
  final pulumi.Input<BackupPolicyMigrationState?>? migrationState,

  /// Describes the mode of backups.
  /// Expected value is 'Continuous'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continuousModeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousModeProperties,
            Map<String, dynamic>
          >(continuousModeProperties, (value) => value.toMap()),
      'migrationState':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyMigrationState,
            Map<String, dynamic>
          >(migrationState, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuousModeProperties: pulumi.decodeOptionalObjectInput(
        map['continuousModeProperties'],
        ContinuousModeProperties.fromMap,
      ),
      migrationState: pulumi.decodeOptionalObjectInput(
        map['migrationState'],
        BackupPolicyMigrationState.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
