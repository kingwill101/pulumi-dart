// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_subscription_secrets_args_doc}
/// Arguments for listSubscriptionSecrets.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_subscription_secrets_args_doc}
class const ListSubscriptionSecretsArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Subscription entity Identifier. The entity represents the association between a user and a product in API Management.
  required final pulumi.Input<String> sid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'sid': sid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sid: pulumi.decodeInput(map['sid'], pulumi.decodeString),
    );
  }
}
