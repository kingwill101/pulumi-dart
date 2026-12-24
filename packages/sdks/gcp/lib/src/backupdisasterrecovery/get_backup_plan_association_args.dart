// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_backup_plan_association_get_backup_plan_association_args_doc}
/// Arguments for getBackupPlanAssociation.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_backup_plan_association_get_backup_plan_association_args_doc}
class const GetBackupPlanAssociationArgs({
  /// The id of Backupplan association resource.
  ///
  /// - - -
  required final pulumi.Input<String> backupPlanAssociationId,

  /// The location in which the Backupplan association resource belongs.
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlanAssociationId': backupPlanAssociationId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlanAssociationId: pulumi.decodeInput(
        map['backupPlanAssociationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
