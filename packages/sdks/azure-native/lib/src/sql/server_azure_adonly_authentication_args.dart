// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_server_azure_adonly_authentication_args_doc}
/// The set of arguments for ServerAzureADOnlyAuthentication.
/// {@endtemplate}
/// {@macro pulumi_sql_server_azure_adonly_authentication_args_doc}
class const ServerAzureADOnlyAuthenticationArgs({
  /// The name of server azure active directory only authentication.
  final pulumi.Input<String?>? authenticationName,

  /// Azure Active Directory only Authentication enabled.
  required final pulumi.Input<bool> azureADOnlyAuthentication,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationName': ?authenticationName,
      'azureADOnlyAuthentication': azureADOnlyAuthentication,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationName: pulumi.decodeOptionalInput(
        map['authenticationName'],
        pulumi.decodeString,
      ),
      azureADOnlyAuthentication: pulumi.decodeInput(
        map['azureADOnlyAuthentication'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
