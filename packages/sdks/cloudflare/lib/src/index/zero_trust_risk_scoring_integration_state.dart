// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustRiskScoringIntegration resources.
class const ZeroTrustRiskScoringIntegrationState({
  final pulumi.Input<String?>? accountId,

  /// The Cloudflare account tag.
  final pulumi.Input<String?>? accountTag,

  /// Whether this integration is enabled. If disabled, no risk changes will be exported to the third-party.
  final pulumi.Input<bool?>? active,

  /// When the integration was created in RFC3339 format.
  final pulumi.Input<String?>? createdAt,

  /// Available values: "Okta".
  final pulumi.Input<String?>? integrationType,

  /// A reference id that can be supplied by the client. Currently this should be set to the Access-Okta IDP ID (a UUIDv4).
  /// https://developers.cloudflare.com/api/operations/access-identity-providers-get-an-access-identity-provider
  final pulumi.Input<String?>? referenceId,

  /// The base url of the tenant, e.g. "https://tenant.okta.com".
  final pulumi.Input<String?>? tenantUrl,

  /// The URL for the Shared Signals Framework configuration, e.g. "/.well-known/sse-configuration/{integration*uuid}/". https://openid.net/specs/openid-sse-framework-1*0.html#rfc.section.6.2.1.
  final pulumi.Input<String?>? wellKnownUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'active': ?active,
      'createdAt': ?createdAt,
      'integrationType': ?integrationType,
      'referenceId': ?referenceId,
      'tenantUrl': ?tenantUrl,
      'wellKnownUrl': ?wellKnownUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountTag: pulumi.decodeOptionalInput(
        map['accountTag'],
        pulumi.decodeString,
      ),
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      integrationType: pulumi.decodeOptionalInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      tenantUrl: pulumi.decodeOptionalInput(
        map['tenantUrl'],
        pulumi.decodeString,
      ),
      wellKnownUrl: pulumi.decodeOptionalInput(
        map['wellKnownUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
