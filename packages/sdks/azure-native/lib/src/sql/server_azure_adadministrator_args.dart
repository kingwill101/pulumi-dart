// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_server_azure_adadministrator_args_doc}
/// The set of arguments for ServerAzureADAdministrator.
/// {@endtemplate}
/// {@macro pulumi_sql_server_azure_adadministrator_args_doc}
class const ServerAzureADAdministratorArgs({
  /// The name of server active directory administrator.
  final pulumi.Input<String?>? administratorName,

  /// Type of the sever administrator.
  final pulumi.Input<dynamic>? administratorType,

  /// Login name of the server administrator.
  required final pulumi.Input<String> login,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// SID (object ID) of the server administrator.
  required final pulumi.Input<String> sid,

  /// Tenant ID of the administrator.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorName': ?administratorName,
      'administratorType': ?administratorType,
      'login': login,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sid': sid,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorName: pulumi.decodeOptionalInput(
        map['administratorName'],
        pulumi.decodeString,
      ),
      administratorType: pulumi.decodeOptionalInput(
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
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
