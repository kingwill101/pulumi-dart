// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_associations_association_rules_config_info_last_backup_error.dart';

class const GetBackupPlanAssociationsAssociationRulesConfigInfo({
  /// A block containing details of the last backup error, if any.
  required final pulumi.Input<
    List<GetBackupPlanAssociationsAssociationRulesConfigInfoLastBackupError>
  >
  lastBackupErrors,

  /// State of last backup taken.
  required final pulumi.Input<String> lastBackupState,

  /// The point in time when the last successful backup was captured from the source.
  required final pulumi.Input<String> lastSuccessfulBackupConsistencyTime,

  /// Backup Rule id fetched from backup plan.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastBackupErrors':
          pulumi.Input.mapInputValue<
            List<
              GetBackupPlanAssociationsAssociationRulesConfigInfoLastBackupError
            >,
            List<Map<String, dynamic>>
          >(
            lastBackupErrors,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupPlanAssociationsAssociationRulesConfigInfoLastBackupError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastBackupState': lastBackupState,
      'lastSuccessfulBackupConsistencyTime':
          lastSuccessfulBackupConsistencyTime,
      'ruleId': ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastBackupErrors: pulumi.decodeInput(
        map['lastBackupErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanAssociationsAssociationRulesConfigInfoLastBackupError
              .fromMap,
        ),
      ),
      lastBackupState: pulumi.decodeInput(
        map['lastBackupState'],
        pulumi.decodeString,
      ),
      lastSuccessfulBackupConsistencyTime: pulumi.decodeInput(
        map['lastSuccessfulBackupConsistencyTime'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
