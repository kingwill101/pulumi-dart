// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_webhook_header.dart';

/// {@template pulumi_index_zero_trust_casb_webhook_zero_trust_casb_webhook_args_doc}
/// The set of arguments for ZeroTrustCasbWebhook.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_casb_webhook_zero_trust_casb_webhook_args_doc}
class const ZeroTrustCasbWebhookArgs({
  required final pulumi.Input<String> accountId,

  /// Type of authentication used for the webhook.
  /// Available values: "Basic Auth", "None", "Bearer Auth", "Static Headers", "HMAC-Signing".
  required final pulumi.Input<String> authenticationType,

  /// Target URL for the webhook configuration. Where resulting data will be sent.
  required final pulumi.Input<String> destinationUrl,

  /// List of custom headers to include in webhook requests.
  final pulumi.Input<List<ZeroTrustCasbWebhookHeader>?>? headers,

  /// Account-specified display label for the webhook configuration.
  required final pulumi.Input<String> label,

  /// Secret key used for HMAC signing when authenticationType is "HMAC-Signing".
  final pulumi.Input<String?>? signingSecret,

  /// Status of the webhook configuration. Defaults to enabled when omitted.
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'authenticationType': authenticationType,
      'destinationUrl': destinationUrl,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustCasbWebhookHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustCasbWebhookHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'label': label,
      'signingSecret': ?signingSecret,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      destinationUrl: pulumi.decodeInput(
        map['destinationUrl'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustCasbWebhookHeader.fromMap),
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      signingSecret: pulumi.decodeOptionalInput(
        map['signingSecret'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
