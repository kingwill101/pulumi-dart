// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_active_directory_administrator_active_directory_administrator_args_doc}
/// The set of arguments for ActiveDirectoryAdministrator.
/// {@endtemplate}
/// {@macro pulumi_postgresql_active_directory_administrator_active_directory_administrator_args_doc}
class const ActiveDirectoryAdministratorArgs({
  /// The login name of the principal to set as the server administrator
  required final pulumi.Input<String> login,

  /// The ID of the principal to set as the server administrator. For a managed identity this should be the Client ID of the identity.
  required final pulumi.Input<String> objectId,

  /// The name of the resource group for the PostgreSQL server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the PostgreSQL Server on which to set the administrator. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverName,

  /// The Azure Tenant ID
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'login': login,
      'objectId': objectId,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
