// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_client_application_secrets_args_doc}
/// Arguments for listClientApplicationSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_client_application_secrets_args_doc}
class const ListClientApplicationSecretsArgs({
  /// Client Application identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> clientApplicationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientApplicationId': clientApplicationId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientApplicationId: pulumi.decodeInput(
        map['clientApplicationId'],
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
