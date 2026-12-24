// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_pub_sub_condition_response.dart';

/// An expression, consisting of an operator and conditions.
class const GooglePrivacyDlpV2PubSubExpressionsResponse({
  /// Conditions to apply to the expression.
  required final pulumi.Input<List<GooglePrivacyDlpV2PubSubConditionResponse>>
  conditions,

  /// The operator to apply to the collection of conditions.
  required final pulumi.Input<String> logicalOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2PubSubConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2PubSubConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalOperator': logicalOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2PubSubConditionResponse.fromMap,
        ),
      ),
      logicalOperator: pulumi.decodeInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
