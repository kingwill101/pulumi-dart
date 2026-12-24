// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_webhook_header.dart';

/// Input properties used for looking up and filtering ZeroTrustCasbWebhook resources.
class const ZeroTrustCasbWebhookState({
  final pulumi.Input<String?>? accountId,

  /// Type of authentication used for the webhook.
  /// Available values: "Basic Auth", "None", "Bearer Auth", "Static Headers", "HMAC-Signing".
  final pulumi.Input<String?>? authenticationType,

  /// Timestamp when the webhook configuration was created.
  final pulumi.Input<String?>? createdAt,

  /// Target URL for the webhook configuration. Where resulting data will be sent.
  final pulumi.Input<String?>? destinationUrl,

  /// List of custom headers to include in webhook requests.
  final pulumi.Input<List<ZeroTrustCasbWebhookHeader>?>? headers,

  /// Account-specified display label for the webhook configuration.
  final pulumi.Input<String?>? label,

  /// Secret key used for HMAC signing when authenticationType is "HMAC-Signing".
  final pulumi.Input<String?>? signingSecret,

  /// Status of the webhook configuration. Defaults to enabled when omitted.
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? status,

  /// Timestamp when the webhook configuration was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// Version number of the configuration.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'authenticationType': ?authenticationType,
      'createdAt': ?createdAt,
      'destinationUrl': ?destinationUrl,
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
      'label': ?label,
      'signingSecret': ?signingSecret,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      destinationUrl: pulumi.decodeOptionalInput(
        map['destinationUrl'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustCasbWebhookHeader.fromMap),
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      signingSecret: pulumi.decodeOptionalInput(
        map['signingSecret'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
