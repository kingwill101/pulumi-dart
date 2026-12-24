// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustRiskScoringIntegration.
class const GetZeroTrustRiskScoringIntegrationResult({
  final String? accountId,

  /// The Cloudflare account tag.
  final String? accountTag,

  /// Whether this integration is enabled and should export changes in risk score.
  final bool? active,

  /// When the integration was created in RFC3339 format.
  final String? createdAt,

  /// The ID of this resource.
  final String? id,
  final String? integrationId,

  /// Available values: "Okta".
  final String? integrationType,

  /// A reference ID defined by the client.
  /// Should be set to the Access-Okta IDP integration ID.
  /// Useful when the risk-score integration needs to be associated with a secondary asset and recalled using that ID.
  final String? referenceId,

  /// The base URL for the tenant. E.g. "https://tenant.okta.com".
  final String? tenantUrl,

  /// The URL for the Shared Signals Framework configuration, e.g. "/.well-known/sse-configuration/{integration*uuid}/". https://openid.net/specs/openid-sse-framework-1*0.html#rfc.section.6.2.1.
  final String? wellKnownUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'active': ?active,
      'createdAt': ?createdAt,
      'id': ?id,
      'integrationId': ?integrationId,
      'integrationType': ?integrationType,
      'referenceId': ?referenceId,
      'tenantUrl': ?tenantUrl,
      'wellKnownUrl': ?wellKnownUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountTag: pulumi.decodeOptional(map['accountTag'], pulumi.decodeString),
      active: pulumi.decodeOptional(map['active'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationId: pulumi.decodeOptional(
        map['integrationId'],
        pulumi.decodeString,
      ),
      integrationType: pulumi.decodeOptional(
        map['integrationType'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptional(
        map['referenceId'],
        pulumi.decodeString,
      ),
      tenantUrl: pulumi.decodeOptional(map['tenantUrl'], pulumi.decodeString),
      wellKnownUrl: pulumi.decodeOptional(
        map['wellKnownUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
