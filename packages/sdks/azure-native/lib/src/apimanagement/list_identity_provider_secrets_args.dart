// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_identity_provider_secrets_args_doc}
/// Arguments for listIdentityProviderSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_identity_provider_secrets_args_doc}
class const ListIdentityProviderSecretsArgs({
  /// Identity Provider Type identifier.
  required final pulumi.Input<String> identityProviderName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProviderName': identityProviderName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProviderName: pulumi.decodeInput(
        map['identityProviderName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
