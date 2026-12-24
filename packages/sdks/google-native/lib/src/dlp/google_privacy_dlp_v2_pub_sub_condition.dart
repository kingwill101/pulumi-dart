// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_pub_sub_condition_minimum_risk_score.dart';
import 'google_privacy_dlp_v2_pub_sub_condition_minimum_sensitivity_score.dart';

/// A condition consisting of a value.
class const GooglePrivacyDlpV2PubSubCondition({
  /// The minimum data risk score that triggers the condition.
  final pulumi.Input<GooglePrivacyDlpV2PubSubConditionMinimumRiskScore?>?
  minimumRiskScore,

  /// The minimum sensitivity level that triggers the condition.
  final pulumi.Input<GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore?>?
  minimumSensitivityScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumRiskScore':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubConditionMinimumRiskScore,
            String
          >(minimumRiskScore, (value) => value.wireValue),
      'minimumSensitivityScore':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore,
            String
          >(minimumSensitivityScore, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumRiskScore: pulumi.decodeEnumOptionalInput(
        map['minimumRiskScore'],
        GooglePrivacyDlpV2PubSubConditionMinimumRiskScore.fromValue,
      ),
      minimumSensitivityScore: pulumi.decodeEnumOptionalInput(
        map['minimumSensitivityScore'],
        GooglePrivacyDlpV2PubSubConditionMinimumSensitivityScore.fromValue,
      ),
    );
  }
}
