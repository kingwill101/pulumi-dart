// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_casb_webhook_get_zero_trust_casb_webhook_args_doc}
/// Arguments for getZeroTrustCasbWebhook.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_casb_webhook_get_zero_trust_casb_webhook_args_doc}
class const GetZeroTrustCasbWebhookArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'webhookId': webhookId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeString),
    );
  }
}
