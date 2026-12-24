// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_group_webhook_receiver_aad_auth.dart';

class const ActionGroupWebhookReceiver({
  /// The `aadAuth` block as defined below.
  ///
  /// &gt; **Note:** Before adding a secure webhook receiver by setting `aadAuth`, please read [the configuration instruction of the AAD application](https://docs.microsoft.com/azure/azure-monitor/platform/action-groups#secure-webhook).
  final pulumi.Input<ActionGroupWebhookReceiverAadAuth?>? aadAuth,

  /// The name of the webhook receiver. Names must be unique (case-insensitive) across all receivers within an action group.
  required final pulumi.Input<String> name,

  /// The URI where webhooks should be sent.
  required final pulumi.Input<String> serviceUri,

  /// Enables or disables the common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuth':
          ?pulumi.Input.mapOptionalInputValue<
            ActionGroupWebhookReceiverAadAuth,
            Map<String, dynamic>
          >(aadAuth, (value) => value.toMap()),
      'name': name,
      'serviceUri': serviceUri,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuth: pulumi.decodeOptionalObjectInput(
        map['aadAuth'],
        ActionGroupWebhookReceiverAadAuth.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
