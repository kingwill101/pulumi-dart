// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_get_flexible_server_get_flexible_server_args_doc}
/// Arguments for getFlexibleServer.
/// {@endtemplate}
/// {@macro pulumi_postgresql_get_flexible_server_get_flexible_server_args_doc}
class const GetFlexibleServerArgs({
  /// The name of this PostgreSQL Flexible Server.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the PostgreSQL Flexible Server exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
