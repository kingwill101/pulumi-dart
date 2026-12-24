// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_association_rules_config_info_last_backup_error.dart';

class const BackupPlanAssociationRulesConfigInfo({
  /// (Output)
  /// google.rpc.Status object to store the last backup error
  /// Structure is documented below.
  final pulumi.Input<
    List<BackupPlanAssociationRulesConfigInfoLastBackupError>?
  >?
  lastBackupErrors,

  /// (Output)
  /// State of last backup taken.
  final pulumi.Input<String?>? lastBackupState,

  /// (Output)
  /// The point in time when the last successful backup was captured from the source
  final pulumi.Input<String?>? lastSuccessfulBackupConsistencyTime,

  /// (Output)
  /// Backup Rule id fetched from backup plan.
  final pulumi.Input<String?>? ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastBackupErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupPlanAssociationRulesConfigInfoLastBackupError>,
            List<Map<String, dynamic>>
          >(
            lastBackupErrors,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPlanAssociationRulesConfigInfoLastBackupError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastBackupState': ?lastBackupState,
      'lastSuccessfulBackupConsistencyTime':
          ?lastSuccessfulBackupConsistencyTime,
      'ruleId': ?ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastBackupErrors: pulumi.decodeOptionalInput(
        map['lastBackupErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPlanAssociationRulesConfigInfoLastBackupError.fromMap,
        ),
      ),
      lastBackupState: pulumi.decodeOptionalInput(
        map['lastBackupState'],
        pulumi.decodeString,
      ),
      lastSuccessfulBackupConsistencyTime: pulumi.decodeOptionalInput(
        map['lastSuccessfulBackupConsistencyTime'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
