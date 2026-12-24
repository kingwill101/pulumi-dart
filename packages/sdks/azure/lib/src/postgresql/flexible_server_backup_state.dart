// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FlexibleServerBackup resources.
class const FlexibleServerBackupState({
  /// The Time (ISO8601 format) at which the backup was completed.
  final pulumi.Input<String?>? completedTime,

  /// Specifies the name of this PostgreSQL Flexible Server Backup. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the PostgreSQL Flexible Server from which to create this PostgreSQL Flexible Server Backup. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedTime': ?completedTime,
      'name': ?name,
      'serverId': ?serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedTime: pulumi.decodeOptionalInput(
        map['completedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
    );
  }
}
