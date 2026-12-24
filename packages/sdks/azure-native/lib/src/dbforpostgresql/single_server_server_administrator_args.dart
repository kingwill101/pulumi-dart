// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_single_server_server_administrator_args_doc}
/// The set of arguments for SingleServerServerAdministrator.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_single_server_server_administrator_args_doc}
class const SingleServerServerAdministratorArgs({
  /// The type of administrator.
  required final pulumi.Input<dynamic> administratorType,

  /// The server administrator login account name.
  required final pulumi.Input<String> login,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The server administrator Sid (Secure ID).
  required final pulumi.Input<String> sid,

  /// The server Active Directory Administrator tenant id.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorType': administratorType,
      'login': login,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sid': sid,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorType: pulumi.decodeInput(
        map['administratorType'],
        (value) => value,
      ),
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sid: pulumi.decodeInput(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
