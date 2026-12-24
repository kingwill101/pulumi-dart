// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTrafficPolicyDocumentRuleSecondary({
  final pulumi.Input<String?>? endpointReference,
  final pulumi.Input<bool?>? evaluateTargetHealth,
  final pulumi.Input<String?>? healthCheck,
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
