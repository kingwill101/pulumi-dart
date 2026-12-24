// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mysql_flexible_server_active_directory_administratory_flexible_server_active_directory_administratory_args_doc}
/// The set of arguments for FlexibleServerActiveDirectoryAdministratory.
/// {@endtemplate}
/// {@macro pulumi_mysql_flexible_server_active_directory_administratory_flexible_server_active_directory_administratory_args_doc}
class const FlexibleServerActiveDirectoryAdministratoryArgs({
  /// The resource ID of the identity used for AAD Authentication.
  required final pulumi.Input<String> identityId,

  /// The login name of the principal to set as the server administrator
  required final pulumi.Input<String> login,

  /// The ID of the principal to set as the server administrator. For a managed identity this should be the Client ID of the identity.
  required final pulumi.Input<String> objectId,

  /// The resource ID of the MySQL Flexible Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,

  /// The Azure Tenant ID.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityId': identityId,
      'login': login,
      'objectId': objectId,
      'serverId': serverId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeInput(map['identityId'], pulumi.decodeString),
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
