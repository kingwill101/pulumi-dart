// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTrafficPolicyDocumentRuleLocation({
  /// Value of a continent.
  final pulumi.Input<String?>? continent,

  /// Value of a country.
  final pulumi.Input<String?>? country,

  /// References to an endpoint.
  final pulumi.Input<String?>? endpointReference,

  /// Indicates whether you want Amazon Route 53 to evaluate the health of the endpoint and route traffic only to healthy endpoints.
  final pulumi.Input<bool?>? evaluateTargetHealth,

  /// If you want to associate a health check with the endpoint or rule.
  final pulumi.Input<String?>? healthCheck,

  /// Indicates whether this set of values represents the default location.
  final pulumi.Input<bool?>? isDefault,

  /// References to a rule.
  final pulumi.Input<String?>? ruleReference,

  /// Value of a subdivision.
  final pulumi.Input<String?>? subdivision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continent': ?continent,
      'country': ?country,
      'endpointReference': ?endpointReference,
      'evaluateTargetHealth': ?evaluateTargetHealth,
      'healthCheck': ?healthCheck,
      'isDefault': ?isDefault,
      'ruleReference': ?ruleReference,
      'subdivision': ?subdivision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continent: pulumi.decodeOptionalInput(
        map['continent'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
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
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      ruleReference: pulumi.decodeOptionalInput(
        map['ruleReference'],
        pulumi.decodeString,
      ),
      subdivision: pulumi.decodeOptionalInput(
        map['subdivision'],
        pulumi.decodeString,
      ),
    );
  }
}
