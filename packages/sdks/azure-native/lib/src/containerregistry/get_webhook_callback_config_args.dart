// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_webhook_callback_config_args_doc}
/// Arguments for getWebhookCallbackConfig.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_webhook_callback_config_args_doc}
class const GetWebhookCallbackConfigArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the webhook.
  required final pulumi.Input<String> webhookName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'webhookName': webhookName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      webhookName: pulumi.decodeInput(map['webhookName'], pulumi.decodeString),
    );
  }
}
