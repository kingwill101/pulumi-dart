// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbPoliciesResultActionsWebhookConfig({
  /// Display name/label of the webhook configuration.
  required final pulumi.Input<String> displayName,

  /// Unique identifier for the webhook configuration.
  required final pulumi.Input<String> webhookConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'webhookConfigId': webhookConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      webhookConfigId: pulumi.decodeInput(
        map['webhookConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
