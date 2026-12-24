// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_migration_state_response.dart';
import 'continuous_mode_properties_response.dart';

/// The object representing continuous mode backup policy.
class const ContinuousModeBackupPolicyResponse({
  /// Configuration values for continuous mode backup
  final pulumi.Input<ContinuousModePropertiesResponse?>?
  continuousModeProperties,

  /// The object representing the state of the migration between the backup policies.
  final pulumi.Input<BackupPolicyMigrationStateResponse?>? migrationState,

  /// Describes the mode of backups.
  /// Expected value is 'Continuous'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continuousModeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousModePropertiesResponse,
            Map<String, dynamic>
          >(continuousModeProperties, (value) => value.toMap()),
      'migrationState':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyMigrationStateResponse,
            Map<String, dynamic>
          >(migrationState, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuousModeProperties: pulumi.decodeOptionalObjectInput(
        map['continuousModeProperties'],
        ContinuousModePropertiesResponse.fromMap,
      ),
      migrationState: pulumi.decodeOptionalObjectInput(
        map['migrationState'],
        BackupPolicyMigrationStateResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
