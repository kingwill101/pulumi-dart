// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_risk_scoring_integration_get_zero_trust_risk_scoring_integration_args_doc}
/// Arguments for getZeroTrustRiskScoringIntegration.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_risk_scoring_integration_get_zero_trust_risk_scoring_integration_args_doc}
class const GetZeroTrustRiskScoringIntegrationArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> integrationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'integrationId': integrationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
    );
  }
}
