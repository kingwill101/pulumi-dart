// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbformysql_azure_adadministrator_args_doc}
/// The set of arguments for AzureADAdministrator.
/// {@endtemplate}
/// {@macro pulumi_dbformysql_azure_adadministrator_args_doc}
class const AzureADAdministratorArgs({
  /// The name of the Azure AD Administrator.
  final pulumi.Input<String?>? administratorName,

  /// Type of the sever administrator.
  final pulumi.Input<dynamic>? administratorType,

  /// The resource id of the identity used for AAD Authentication.
  final pulumi.Input<String?>? identityResourceId,

  /// Login name of the server administrator.
  final pulumi.Input<String?>? login,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// SID (object ID) of the server administrator.
  final pulumi.Input<String?>? sid,

  /// Tenant ID of the administrator.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorName': ?administratorName,
      'administratorType': ?administratorType,
      'identityResourceId': ?identityResourceId,
      'login': ?login,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sid': ?sid,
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
      identityResourceId: pulumi.decodeOptionalInput(
        map['identityResourceId'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
