// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressionsCondition({
  /// The minimum data risk score that triggers the condition.
  /// Possible values are: `HIGH`, `MEDIUM_OR_HIGH`.
  final pulumi.Input<String?>? minimumRiskScore,

  /// The minimum sensitivity level that triggers the condition.
  /// Possible values are: `HIGH`, `MEDIUM_OR_HIGH`.
  final pulumi.Input<String?>? minimumSensitivityScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumRiskScore': ?minimumRiskScore,
      'minimumSensitivityScore': ?minimumSensitivityScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumRiskScore: pulumi.decodeOptionalInput(
        map['minimumRiskScore'],
        pulumi.decodeString,
      ),
      minimumSensitivityScore: pulumi.decodeOptionalInput(
        map['minimumSensitivityScore'],
        pulumi.decodeString,
      ),
    );
  }
}
