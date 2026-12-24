// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_webhook_header.dart';

/// Result data returned by getZeroTrustCasbWebhook.
class const GetZeroTrustCasbWebhookResult({
  final String? accountId,

  /// Type of authentication used for the webhook.
  /// Available values: "Basic Auth", "None", "Bearer Auth", "Static Headers", "HMAC-Signing".
  final String? authenticationType,

  /// Timestamp when the webhook configuration was created.
  final String? createdAt,

  /// Target URL for the webhook configuration. Where resulting data will be sent.
  final String? destinationUrl,

  /// List of header keys configured for this webhook. Values are not included for security reasons.
  final List<GetZeroTrustCasbWebhookHeader>? headers,

  /// The ID of this resource.
  final String? id,

  /// Account-specified display label for the webhook configuration.
  final String? label,

  /// Current status of the webhook configuration. If disabled, data cannot be sent through this configuration.
  /// Available values: "enabled", "disabled".
  final String? status,

  /// Timestamp when the webhook configuration was last updated.
  final String? updatedAt,

  /// Version number of the configuration.
  final int? version,
  final String? webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'authenticationType': ?authenticationType,
      'createdAt': ?createdAt,
      'destinationUrl': ?destinationUrl,
      'headers': ?switch (headers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCasbWebhookHeader,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'label': ?label,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'version': ?version,
      'webhookId': ?webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      authenticationType: pulumi.decodeOptional(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      destinationUrl: pulumi.decodeOptional(
        map['destinationUrl'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptional(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbWebhookHeader.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
      webhookId: pulumi.decodeOptional(map['webhookId'], pulumi.decodeString),
    );
  }
}
