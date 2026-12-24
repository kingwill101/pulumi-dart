// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustRiskScoringIntegrationsResult({
  /// The Cloudflare account tag.
  required final pulumi.Input<String> accountTag,

  /// Whether this integration is enabled and should export changes in risk score.
  required final pulumi.Input<bool> active,

  /// When the integration was created in RFC3339 format.
  required final pulumi.Input<String> createdAt,

  /// The id of the integration, a UUIDv4.
  required final pulumi.Input<String> id,

  /// Available values: "Okta".
  required final pulumi.Input<String> integrationType,

  /// A reference ID defined by the client.
  /// Should be set to the Access-Okta IDP integration ID.
  /// Useful when the risk-score integration needs to be associated with a secondary asset and recalled using that ID.
  required final pulumi.Input<String> referenceId,

  /// The base URL for the tenant. E.g. "https://tenant.okta.com".
  required final pulumi.Input<String> tenantUrl,

  /// The URL for the Shared Signals Framework configuration, e.g. "/.well-known/sse-configuration/{integration*uuid}/". https://openid.net/specs/openid-sse-framework-1*0.html#rfc.section.6.2.1.
  required final pulumi.Input<String> wellKnownUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTag': accountTag,
      'active': active,
      'createdAt': createdAt,
      'id': id,
      'integrationType': integrationType,
      'referenceId': referenceId,
      'tenantUrl': tenantUrl,
      'wellKnownUrl': wellKnownUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTag: pulumi.decodeInput(map['accountTag'], pulumi.decodeString),
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      integrationType: pulumi.decodeInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeInput(map['referenceId'], pulumi.decodeString),
      tenantUrl: pulumi.decodeInput(map['tenantUrl'], pulumi.decodeString),
      wellKnownUrl: pulumi.decodeInput(
        map['wellKnownUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
