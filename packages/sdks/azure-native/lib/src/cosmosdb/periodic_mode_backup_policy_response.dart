// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_migration_state_response.dart';
import 'periodic_mode_properties_response.dart';

/// The object representing periodic mode backup policy.
class const PeriodicModeBackupPolicyResponse({
  /// The object representing the state of the migration between the backup policies.
  final pulumi.Input<BackupPolicyMigrationStateResponse?>? migrationState,

  /// Configuration values for periodic mode backup
  final pulumi.Input<PeriodicModePropertiesResponse?>? periodicModeProperties,

  /// Describes the mode of backups.
  /// Expected value is 'Periodic'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationState':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyMigrationStateResponse,
            Map<String, dynamic>
          >(migrationState, (value) => value.toMap()),
      'periodicModeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PeriodicModePropertiesResponse,
            Map<String, dynamic>
          >(periodicModeProperties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationState: pulumi.decodeOptionalObjectInput(
        map['migrationState'],
        BackupPolicyMigrationStateResponse.fromMap,
      ),
      periodicModeProperties: pulumi.decodeOptionalObjectInput(
        map['periodicModeProperties'],
        PeriodicModePropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
