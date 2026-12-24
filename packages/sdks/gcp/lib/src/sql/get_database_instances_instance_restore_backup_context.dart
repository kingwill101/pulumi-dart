// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceRestoreBackupContext({
  /// The ID of the backup run to restore from.
  required final pulumi.Input<int> backupRunId,

  /// The ID of the instance that the backup was taken from.
  required final pulumi.Input<String> instanceId,

  /// The ID of the project in which the resources belong. If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRunId': backupRunId,
      'instanceId': instanceId,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRunId: pulumi.decodeInput(map['backupRunId'], pulumi.decodeInt),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
