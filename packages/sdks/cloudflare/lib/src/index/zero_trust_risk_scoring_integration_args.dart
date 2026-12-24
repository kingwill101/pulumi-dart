// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_risk_scoring_integration_zero_trust_risk_scoring_integration_args_doc}
/// The set of arguments for ZeroTrustRiskScoringIntegration.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_risk_scoring_integration_zero_trust_risk_scoring_integration_args_doc}
class const ZeroTrustRiskScoringIntegrationArgs({
  required final pulumi.Input<String> accountId,

  /// Whether this integration is enabled. If disabled, no risk changes will be exported to the third-party.
  final pulumi.Input<bool?>? active,

  /// Available values: "Okta".
  required final pulumi.Input<String> integrationType,

  /// A reference id that can be supplied by the client. Currently this should be set to the Access-Okta IDP ID (a UUIDv4).
  /// https://developers.cloudflare.com/api/operations/access-identity-providers-get-an-access-identity-provider
  final pulumi.Input<String?>? referenceId,

  /// The base url of the tenant, e.g. "https://tenant.okta.com".
  required final pulumi.Input<String> tenantUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'active': ?active,
      'integrationType': integrationType,
      'referenceId': ?referenceId,
      'tenantUrl': tenantUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      integrationType: pulumi.decodeInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      tenantUrl: pulumi.decodeInput(map['tenantUrl'], pulumi.decodeString),
    );
  }
}
