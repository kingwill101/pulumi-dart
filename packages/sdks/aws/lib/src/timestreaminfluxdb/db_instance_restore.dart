// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbInstanceRestore({
  /// Whether to restore to a new resource (`NEW_RESOURCE`, the default) or replace an existing resource (`REPLACE_EXISTING`). Only `NEW_RESOURCE` is currently supported.
  final pulumi.Input<String?>? restoreMode,

  /// Point in time to restore to, in RFC3339 format. Only applies to `CONTINUOUS` backups.
  final pulumi.Input<String?>? restoreToTime,

  /// Identifier of the backup to restore from.
  ///
  /// **Note**: The following arguments do updates in-place: `dbBackupConfiguration`, `dbParameterGroupIdentifier`, `logDeliveryConfiguration`, `maintenanceSchedule`, `port`, `deploymentType`, `dbInstanceType`, and `tags`. Changes to any other argument after a DB instance has been deployed will cause destruction and re-creation of the DB instance. Additionally, when `dbParameterGroupIdentifier` is added to a DB instance or modified, the DB instance will be updated in-place but if `dbParameterGroupIdentifier` is removed from a DB instance, the DB instance will be destroyed and re-created.
  required final pulumi.Input<String> sourceDbBackupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restoreMode': ?restoreMode,
      'restoreToTime': ?restoreToTime,
      'sourceDbBackupId': sourceDbBackupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restoreMode: pulumi.decodeOptionalInput(
        map['restoreMode'],
        pulumi.decodeString,
      ),
      restoreToTime: pulumi.decodeOptionalInput(
        map['restoreToTime'],
        pulumi.decodeString,
      ),
      sourceDbBackupId: pulumi.decodeInput(
        map['sourceDbBackupId'],
        pulumi.decodeString,
      ),
    );
  }
}
