// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_flexible_server_backup_flexible_server_backup_args_doc}
/// The set of arguments for FlexibleServerBackup.
/// {@endtemplate}
/// {@macro pulumi_postgresql_flexible_server_backup_flexible_server_backup_args_doc}
class const FlexibleServerBackupArgs({
  /// Specifies the name of this PostgreSQL Flexible Server Backup. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the PostgreSQL Flexible Server from which to create this PostgreSQL Flexible Server Backup. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'serverId': serverId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
    );
  }
}
