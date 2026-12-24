// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTrafficPolicyDocumentRulePrimary({
  /// References to an endpoint.
  final pulumi.Input<String?>? endpointReference,

  /// Indicates whether you want Amazon Route 53 to evaluate the health of the endpoint and route traffic only to healthy endpoints.
  final pulumi.Input<bool?>? evaluateTargetHealth,

  /// If you want to associate a health check with the endpoint or rule.
  final pulumi.Input<String?>? healthCheck,

  /// References to a rule.
  final pulumi.Input<String?>? ruleReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointReference': ?endpointReference,
      'evaluateTargetHealth': ?evaluateTargetHealth,
      'healthCheck': ?healthCheck,
      'ruleReference': ?ruleReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointReference: pulumi.decodeOptionalInput(
        map['endpointReference'],
        pulumi.decodeString,
      ),
      evaluateTargetHealth: pulumi.decodeOptionalInput(
        map['evaluateTargetHealth'],
        pulumi.decodeBool,
      ),
      healthCheck: pulumi.decodeOptionalInput(
        map['healthCheck'],
        pulumi.decodeString,
      ),
      ruleReference: pulumi.decodeOptionalInput(
        map['ruleReference'],
        pulumi.decodeString,
      ),
    );
  }
}
