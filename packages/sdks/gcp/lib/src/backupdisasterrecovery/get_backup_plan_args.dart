// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_backup_plan_get_backup_plan_args_doc}
/// Arguments for getBackupPlan.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_backup_plan_get_backup_plan_args_doc}
class const GetBackupPlanArgs({
  required final pulumi.Input<String> backupPlanId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlanId': backupPlanId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlanId: pulumi.decodeInput(
        map['backupPlanId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
