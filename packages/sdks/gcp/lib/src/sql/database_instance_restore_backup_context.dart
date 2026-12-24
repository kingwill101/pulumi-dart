// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceRestoreBackupContext({
  /// The ID of the backup run to restore from.
  required final pulumi.Input<int> backupRunId,

  /// The ID of the instance that the backup was taken from. If left empty,
  /// this instance's ID will be used.
  final pulumi.Input<String?>? instanceId,

  /// The full project ID of the source instance.`
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRunId': backupRunId,
      'instanceId': ?instanceId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRunId: pulumi.decodeInput(map['backupRunId'], pulumi.decodeInt),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
