// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_webhooks_result_header.dart';

class const GetZeroTrustCasbWebhooksResult({
  /// Type of authentication used for the webhook.
  /// Available values: "Basic Auth", "None", "Bearer Auth", "Static Headers", "HMAC-Signing".
  required final pulumi.Input<String> authenticationType,

  /// Timestamp when the webhook configuration was created.
  required final pulumi.Input<String> createdAt,

  /// Target URL for the webhook configuration. Where resulting data will be sent.
  required final pulumi.Input<String> destinationUrl,

  /// List of header keys configured for this webhook. Values are not included for security reasons.
  required final pulumi.Input<List<GetZeroTrustCasbWebhooksResultHeader>>
  headers,

  /// Unique identifier for the specific webhook configuration.
  required final pulumi.Input<String> id,

  /// Account-specified display label for the webhook configuration.
  required final pulumi.Input<String> label,

  /// Current status of the webhook configuration. If disabled, data cannot be sent through this configuration.
  /// Available values: "enabled", "disabled".
  required final pulumi.Input<String> status,

  /// Timestamp when the webhook configuration was last updated.
  required final pulumi.Input<String> updatedAt,

  /// Version number of the configuration.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'createdAt': createdAt,
      'destinationUrl': destinationUrl,
      'headers':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCasbWebhooksResultHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCasbWebhooksResultHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'label': label,
      'status': status,
      'updatedAt': updatedAt,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      destinationUrl: pulumi.decodeInput(
        map['destinationUrl'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCasbWebhooksResultHeader.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
