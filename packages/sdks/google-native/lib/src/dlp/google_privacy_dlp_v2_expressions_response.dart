// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_conditions_response.dart';

/// An expression, consisting of an operator and conditions.
class const GooglePrivacyDlpV2ExpressionsResponse({
  /// Conditions to apply to the expression.
  required final pulumi.Input<GooglePrivacyDlpV2ConditionsResponse> conditions,

  /// The operator to apply to the result of conditions. Default and currently only supported value is `AND`.
  required final pulumi.Input<String> logicalOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ConditionsResponse,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'logicalOperator': logicalOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeObjectInput(
        map['conditions'],
        GooglePrivacyDlpV2ConditionsResponse.fromMap,
      ),
      logicalOperator: pulumi.decodeInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
