// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A condition consisting of a value.
class const GooglePrivacyDlpV2PubSubConditionResponse({
  /// The minimum data risk score that triggers the condition.
  required final pulumi.Input<String> minimumRiskScore,

  /// The minimum sensitivity level that triggers the condition.
  required final pulumi.Input<String> minimumSensitivityScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumRiskScore': minimumRiskScore,
      'minimumSensitivityScore': minimumSensitivityScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumRiskScore: pulumi.decodeInput(
        map['minimumRiskScore'],
        pulumi.decodeString,
      ),
      minimumSensitivityScore: pulumi.decodeInput(
        map['minimumSensitivityScore'],
        pulumi.decodeString,
      ),
    );
  }
}
