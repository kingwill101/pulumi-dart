// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_open_id_connect_provider_secrets_args_doc}
/// Arguments for listOpenIdConnectProviderSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_open_id_connect_provider_secrets_args_doc}
class const ListOpenIdConnectProviderSecretsArgs({
  /// Identifier of the OpenID Connect Provider.
  required final pulumi.Input<String> opid,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opid': opid,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opid: pulumi.decodeInput(map['opid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
