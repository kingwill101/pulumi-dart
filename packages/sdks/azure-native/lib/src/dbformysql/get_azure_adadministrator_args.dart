// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbformysql_get_azure_adadministrator_args_doc}
/// Arguments for getAzureADAdministrator.
/// {@endtemplate}
/// {@macro pulumi_dbformysql_get_azure_adadministrator_args_doc}
class const GetAzureADAdministratorArgs({
  /// The name of the Azure AD Administrator.
  required final pulumi.Input<String> administratorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorName': administratorName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorName: pulumi.decodeInput(
        map['administratorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
