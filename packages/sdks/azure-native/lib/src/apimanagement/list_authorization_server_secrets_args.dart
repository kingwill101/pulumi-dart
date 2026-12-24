// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_authorization_server_secrets_args_doc}
/// Arguments for listAuthorizationServerSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_authorization_server_secrets_args_doc}
class const ListAuthorizationServerSecretsArgs({
  /// Identifier of the authorization server.
  required final pulumi.Input<String> authsid,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authsid': authsid,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authsid: pulumi.decodeInput(map['authsid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
