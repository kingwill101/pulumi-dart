// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbPolicyActionsWebhookConfig({
  /// The ID of the webhook configuration to use.
  required final pulumi.Input<String> webhookConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'webhookConfigId': webhookConfigId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhookConfigId: pulumi.decodeInput(
        map['webhookConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
