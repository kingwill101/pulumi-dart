// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DbClusterRestore {
  /// Whether to restore to a new resource (`NEW_RESOURCE`, the default) or replace an existing resource (`REPLACE_EXISTING`). Only `NEW_RESOURCE` is currently supported.
  final pulumi.Input<String?>? restoreMode;
  /// Point in time to restore to, in RFC3339 format. Only applies to `CONTINUOUS` backups.
  final pulumi.Input<String?>? restoreToTime;
  /// Identifier of the backup to restore from. The backup must have been taken from a DB cluster.
  ///
  /// **Note**: The following arguments do updates in-place: `dbBackupConfiguration`, `dbParameterGroupIdentifier`, `logDeliveryConfiguration`, `maintenanceSchedule`, `port`, `dbInstanceType`, `failoverMode`, and `tags`. Changes to any other argument after a cluster has been deployed will cause destruction and re-creation of the cluster. Additionally, when `dbParameterGroupIdentifier` is added to a cluster or modified, the cluster will be updated in-place but if `dbParameterGroupIdentifier` is removed from a cluster, the cluster will be destroyed and re-created.
  final pulumi.Input<String> sourceDbBackupId;

  /// Creates a new [DbClusterRestore].
  /// [restoreMode] Whether to restore to a new resource (`NEW_RESOURCE`, the default) or replace an existing resource (`REPLACE_EXISTING`). Only `NEW_RESOURCE` is currently supported.
  /// [restoreToTime] Point in time to restore to, in RFC3339 format. Only applies to `CONTINUOUS` backups.
  /// [sourceDbBackupId] Identifier of the backup to restore from. The backup must have been taken from a DB cluster.
  const DbClusterRestore({
    this.restoreMode,
    this.restoreToTime,
    required this.sourceDbBackupId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restoreMode': ?restoreMode,
      'restoreToTime': ?restoreToTime,
      'sourceDbBackupId': sourceDbBackupId,
    };
  }

  factory DbClusterRestore.fromMap(Map<String, dynamic> map) {
    return DbClusterRestore(
      restoreMode: (() { final guardedValue = map['restoreMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      restoreToTime: (() { final guardedValue = map['restoreToTime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      sourceDbBackupId: pulumi.Input.fromValue(map['sourceDbBackupId'] as String),
    );
  }
}
